// Runs the Shelly supervisor script (../shelly/reflow_supervisor.js) under
// Node.js with a stand-in for the Shelly's scripting API, and checks each trip.
// Usage: node shelly_script_test.js   (run.sh does this too)
'use strict';
const fs = require('fs');
const path = require('path');
const source = fs.readFileSync(path.join(__dirname, '..', 'shelly', 'reflow_supervisor.js'), 'utf8');

// A fake Shelly: one switch, a KVS, uptime, timers, status handlers. `setup` changes
// the device before the script starts.
function makeShelly(setup) {
  const dev = {
    uptime: 100, output: false, apower: 0, tC: 40, kvs: {}, kvsRev: 7, countdown: 0, showTimer: true, offCalls: 0, prints: [], events: [],
    timers: [], handlers: [], queue: [],
  };
  // As on the device, every write to the store raises its revision number.
  dev.kvs = new Proxy(dev.kvs, {
    set(store, key, value) { store[key] = value; if (dev.kvsRev !== undefined) dev.kvsRev++; return true; },
  });
  function setOutput(on) {
    if (dev.output === on) return;
    dev.output = on;
    if (!on) { dev.apower = 0; dev.countdown = 0; }
    // Status handlers run after the current callback, as on the device.
    dev.queue.push(() => dev.handlers.forEach(h => h({ component: 'switch:0', name: 'switch', id: 0, delta: { id: 0, output: on } })));
  }
  const Shelly = {
    getComponentStatus(name) {
      if (name === 'sys') return Object.assign({ uptime: dev.uptime }, dev.kvsRev === undefined ? {} : { kvs_rev: dev.kvsRev });
      // The timer fields are there only while a timer runs.
      return Object.assign({ id: 0, output: dev.output, apower: dev.apower, temperature: { tC: dev.tC, tF: dev.tC * 1.8 + 32 } },
        dev.countdown && dev.showTimer ? { timer_started_at: 1626935739.79, timer_duration: dev.countdown } : {});
    },
    call(method, params, cb) {
      if (method === 'Switch.Set') {
        const was = dev.output;
        if (!params.on) dev.offCalls++;
        setOutput(!!params.on);
        if (cb) dev.queue.push(() => cb({ was_on: was }, 0, ''));
      } else if (method === 'KVS.Get') {
        const has = Object.prototype.hasOwnProperty.call(dev.kvs, params.key);
        dev.queue.push(() => (has ? cb({ etag: 'x', value: dev.kvs[params.key] }, 0, '') : cb(null, -105, 'not found')));
      } else {
        throw new Error('script called an API the test does not provide: ' + method);
      }
    },
    emitEvent(name, data) { dev.events.push({ name, data }); },
    addStatusHandler(fn) { dev.handlers.push(fn); },
  };
  const Timer = { set(ms, repeat, fn) { dev.timers.push({ ms, repeat, fn, next: ms }); return dev.timers.length; } };
  const print = (...a) => dev.prints.push(a.join(' '));
  if (setup) setup(dev);
  new Function('Shelly', 'Timer', 'print', source)(Shelly, Timer, print);

  dev.drain = () => { while (dev.queue.length) dev.queue.shift()(); };
  // Something outside the script closes the relay (controller heartbeat, app).
  dev.close = (watts) => { setOutput(true); dev.apower = watts; dev.drain(); };
  // The controller's calls: Switch.Set with toggle_after=30, Switch.Set off, KVS.Set.
  dev.arm = (watts) => { dev.close(watts); dev.countdown = 30; };
  dev.open = () => { setOutput(false); dev.drain(); };
  dev.publish = (active) => { dev.kvs.reflow_active = active ? 'true' : 'false'; };
  // Advance time in 1 s steps, firing timers.
  dev.run = (seconds, each) => {
    for (let i = 0; i < seconds; i++) {
      dev.uptime += 1;
      for (const t of dev.timers) {
        t.next -= 1000;
        if (t.next <= 0) { t.next += t.ms; t.fn(); }
      }
      dev.drain();
      if (each) each(dev);
    }
  };
  return dev;
}

let failed = 0, count = 0;
function test(name, fn) {
  count++;
  try {
    fn();
    console.log('  ' + name);
  } catch (e) {
    failed++;
    console.log('  ' + name + '\n    FAILED: ' + e.message);
  }
}
function check(cond, what) { if (!cond) throw new Error(what); }
const tripped = (dev, text) => dev.events.some(e => e.name === 'reflow_trip' && e.data.reason.indexOf(text) >= 0);

console.log('Shelly supervisor script');

test('a normal 6 minute run is left alone', () => {
  const d = makeShelly();
  d.kvs.reflow_active = 'true';
  d.close(1150);
  d.run(360);
  check(d.output && d.events.length === 0, 'relay was opened: ' + JSON.stringify(d.events));
});

test('reflow_active stored as a real boolean also counts', () => {
  const d = makeShelly();
  d.kvs.reflow_active = true;
  d.close(1150);
  d.run(60);
  check(d.output && d.events.length === 0, 'relay was opened');
});

test('relay closed for more than 15 minutes: trip', () => {
  const d = makeShelly();
  d.kvs.reflow_active = 'true';
  d.close(600);
  d.run(14 * 60);
  check(d.output, 'tripped early');
  d.run(70);
  check(!d.output && tripped(d, 'max on-time'), 'no max on-time trip');
});

test('Shelly above 70 C: trip', () => {
  const d = makeShelly();
  d.kvs.reflow_active = 'true';
  d.close(1150);
  d.run(30);
  d.tC = 75;
  d.run(4);
  check(!d.output && tripped(d, 'over temperature'), 'no over-temperature trip');
});

test('oven draws power while the controller says idle: trip within 10 s', () => {
  const d = makeShelly();
  d.kvs.reflow_active = 'false';
  d.close(1150);
  d.run(4);
  check(d.output, 'tripped before IDLE_TRIP_S');
  d.run(6);
  check(!d.output && tripped(d, 'idle'), 'no idle-power trip');
});

test('no reflow_active key at all counts as idle', () => {
  const d = makeShelly();
  d.close(1150);
  d.run(10);
  check(!d.output && tripped(d, 'idle'), 'no idle-power trip');
});

test('relay closed but nothing drawn while idle: left alone', () => {
  const d = makeShelly();
  d.kvs.reflow_active = 'false';
  d.close(2);
  d.run(120);
  check(d.output && d.events.length === 0, 'relay was opened');
});

test('the first seconds of a run, before reflow_active arrives, do not trip', () => {
  const d = makeShelly();
  d.kvs.reflow_active = 'false';
  d.close(1150);
  d.run(3);
  d.kvs.reflow_active = 'true';
  d.run(60);
  check(d.output && d.events.length === 0, 'relay was opened');
});

test('after a trip the relay is re-opened at once for 5 minutes, then released', () => {
  const d = makeShelly();
  d.kvs.reflow_active = 'true';
  d.close(1150);
  d.tC = 80;
  d.run(4);
  check(!d.output, 'no trip');
  d.tC = 40;
  let closedSeconds = 0;
  // A controller that keeps sending its heartbeat every 15 s.
  d.run(280, dev => {
    if (dev.uptime % 15 === 0) dev.close(1150);
    if (dev.output) closedSeconds++;
  });
  check(closedSeconds === 0, 'relay stayed closed for ' + closedSeconds + ' s during the lockout');
  d.run(30);
  d.close(1150);
  d.run(20);
  check(d.output, 'relay still held open after the lockout ended');
});

test('reflow_active counts for one run: once its relay has opened, power is idle power again', () => {
  const d = makeShelly();
  d.arm(1150);
  d.publish(true);
  d.run(100);
  check(d.output && d.events.length === 0, 'the run itself was stopped');
  d.open();                                  // and nothing new is published
  d.run(60);
  d.close(1150);
  d.run(4);
  check(d.output, 'tripped before IDLE_TRIP_S');
  d.run(6);
  check(!d.output && tripped(d, 'idle'), 'no idle-power trip');
});

test('a reflow_active stored before the script started does not count either', () => {
  const d = makeShelly(dev => { dev.kvs.reflow_active = 'true'; });
  d.run(20);
  d.close(1150);
  d.run(10);
  check(!d.output && tripped(d, 'idle'), 'no idle-power trip');
});

test('script started in the middle of a run: the run is left alone', () => {
  const d = makeShelly(dev => { dev.kvs.reflow_active = 'true'; dev.output = true; dev.apower = 1150; dev.countdown = 30; });
  d.run(300);
  check(d.output && d.events.length === 0, 'relay was opened');
});

// A controller's normal day: run, cooling with the relay open, idle, next run.
// Every gap from 0 to 5 s between the calls, against the script's 2 s poll.
function twoRuns(d, cooling, idle, delay) {
  d.publish(false);
  d.run(5);
  for (let i = 0; i < 2; i++) {
    d.arm(0);
    d.run(delay);
    d.publish(true);
    d.run(5);
    d.arm(1150);
    d.run(120);
    d.open();
    d.run(cooling);
    d.publish(false);
    d.run(idle);
  }
  return d.events.length === 0;
}
test('runs one after the other are left alone, however short the pause', () => {
  for (const timer of [true, false])         // either sign of a new run is enough on its own
    for (let cooling = 0; cooling <= 5; cooling++)
      for (let idle = 0; idle <= 5; idle++)
        for (let delay = 0; delay <= 3; delay++)
          check(twoRuns(makeShelly(dev => { dev.showTimer = timer; }), cooling, idle, delay),
            'trip with pauses ' + [cooling, idle, delay]);
});

test('a Shelly that reports neither kvs_rev nor its timer: runs are left alone', () => {
  check(twoRuns(makeShelly(dev => { dev.kvsRev = undefined; dev.showTimer = false; }), 60, 60, 1), 'relay was opened');
});

// STOP and START while a call is being answered: the controller has no change to publish.
test('a new run under the same reflow_active, with the heartbeat timer: left alone', () => {
  const d = makeShelly();
  d.arm(1150);
  d.publish(true);
  d.run(60);
  d.open();
  d.run(3);
  d.arm(1150);
  d.run(120);
  check(d.output && d.events.length === 0, 'relay was opened');
});

console.log((count - failed) + ' of ' + count + ' script tests passed');
process.exit(failed ? 1 : 0);
