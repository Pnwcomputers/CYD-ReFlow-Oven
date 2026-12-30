# To-do

The next steps for this project, in order. The bigger picture is in [ROADMAP.md](ROADMAP.md).

**Picking up work (people and AI sessions)**

1. Take the first open item that needs nothing and whose issue has the label `agent-ready`. Only Jon adds that label.
2. Check the item against the current code first. If it's wrong or already done, correct this file instead.
3. One item, one branch, one draft pull request. Put `Closes #<issue>` in it, and move the item to Done here in the same pull request.
4. If an earlier automated pull request is still waiting in this repository, stop. Don't start another.
5. Never merge, release, change secrets or settings, or call something tested that wasn't run. Say what was not tested.
6. Items that need Jon, hardware, Windows, a server, a live deploy or a decision wait for him. Prepare what you can and say so in the issue.

New ideas go in as proposals, at the end, marked "proposal" under From.

This project switches mains heat. A change to the firmware, the Shelly script or the wiring isn't done until Jon has tried it on the real hardware, even when every PC test passes. Enclosure, CAD and print design is Jon's own work: don't change it from here.

## Open

### OVEN-03: The ESP32-C5 compile job has passed on GitHub

- **Milestone:** M1
- **Needs:** nothing
- **From:** firmware/host_test/README.md ("What it does not check")
- **Why:** The PC test uses stand-ins for the Arduino core and LovyanGFX, so it can't catch a sketch that no longer builds for the real chip. The Checks workflow now has a job for that, with the ESP32 core 3.3.13 and LovyanGFX 1.3.2, and both READMEs name those versions. The job was written without running it.
- **Where:** .github/workflows/checks.yml (job `compile`)
- **Done when:** the job is green on GitHub in under 10 minutes, and a deliberate mistake in a sketch, on a branch that is not merged, makes it fail.
- **Issue:** none yet

### OVEN-05: One 15-minute limit ends a run, not two at once

- **Milestone:** M3
- **Needs:** decision, hardware
- **From:** review of Dec 29
- **Why:** The firmware stops 15 minutes after heating starts, about 905 s after the relay closed in the simulator. The Shelly script trips once the relay has been closed for 15 minutes. So a run that reaches the limit can end with either message, and can also start the script's 5-minute lockout. Both stop the heat. Jon decides which should come first, and by how much.
- **Where:** firmware/reflow_controller/config.h (`MAX_RUN_MS`), firmware/shelly/reflow_supervisor.js (`MAX_ON_S`)
- **Done when:** the chosen order is written in the firmware README, a PC test holds the two limits to it, and Jon has seen it on the real Shelly with a lamp.
- **Issue:** none yet

### OVEN-06: The box is printed and the parts fit

- **Milestone:** M2
- **Needs:** Jon, hardware
- **From:** README roadmap
- **Why:** v14.0 has only passed CAD and slicer checks. This is Jon's bench list, not design work for an AI session.
- **Where:** docs/BUILD-GUIDE.md sections 2 and 4, docs/AUDIT-v14_0.md
- **Done when:** Jon has noted: which lid and front panel versions are printed; the coupon results (socket, inlet, DROK meter, display, pilot holes); no support warning in Bambu Studio; the v14.0 bottom and clamps printed in ASA; the three caliper checks in the audit; a third 5-port Wago on hand; the fuse body is ceramic; and the rating molded on the FILSHU inlet.
- **Issue:** none yet

### OVEN-07: The display board passes its bench checks

- **Milestone:** M2
- **Needs:** Jon, hardware
- **From:** README roadmap
- **Why:** Screen orientation, colours, touch and the SSR's drive voltage are only read from schematics so far. USB power only, no mains.
- **Where:** docs/BUILD-GUIDE.md section 3 and section 7 steps 1 and 2, firmware/bench_test/
- **Done when:** Jon has noted: the colour bars and "TOP" are right; at least 3.0 V across T3 and T4 with the SSR on; the SSR LED stays off through power-up, RESET and flashing; the thermocouple reads room temperature; and with `SHELLY_REQUIRED false` a run aborts when the probe is unplugged. `SHELLY_REQUIRED` is back to `true` afterwards.
- **Issue:** none yet

### OVEN-08: The wired box switches a lamp safely

- **Milestone:** M3
- **Needs:** Jon, hardware
- **From:** README roadmap
- **Why:** This is the first time mains, the SSR and the real Shelly work together, and the first time the firmware reads a real Shelly's answers.
- **Where:** docs/BUILD-GUIDE.md sections 4, 6 and 7 step 3, README.md (final safety checklist)
- **Done when:** the README's final safety checklist is ticked, the Shelly is set up with its script, every lamp test in the build guide passes, and the serial log shows `# SSR off, Shelly reads` near 0 W with no `Shelly status not understood` line.
- **Issue:** none yet

### OVEN-10: The updated Shelly script is loaded and passes with a lamp

- **Milestone:** M3
- **Needs:** Jon, hardware
- **From:** review of Dec 29
- **Why:** The script now counts `reflow_active` for one run only, so its idle-power trip is on again as soon as a run's relay has opened. The PC tests pass, but they use a stand-in for the Shelly. On the real one the script relies on two status fields, `kvs_rev` and `timer_duration`.
- **Where:** firmware/shelly/reflow_supervisor.js, docs/BUILD-GUIDE.md section 6 step 2 and section 7 step 3
- **Done when:** the current script is on the Shelly (pasted, saved, restarted, "Run on startup" on); `/rpc/Sys.GetStatus` shows `kvs_rev` going up between two runs; `/rpc/Switch.GetStatus?id=0` shows `timer_duration` during a run; and two lamp runs in a row, the second started right after STOP, end without a "REFLOW SUPERVISOR TRIP" line in the script log.
- **Issue:** none yet

### OVEN-09: The oven runs a profile and is tuned from its own log

- **Milestone:** M4
- **Needs:** Jon, hardware
- **From:** README roadmap
- **Why:** The PID gains are guesses for a 1150 W oven, and how warm the Shelly gets with the lid closed is unknown (it is rated for 40 °C ambient).
- **Where:** docs/BUILD-GUIDE.md section 5 and section 7 steps 4 and 5, firmware/reflow_controller/config.h
- **Done when:** the thermal run (10 minutes at 100 %, 30 minutes at 50 %, lid closed) and a supervised empty-oven run are done, the Shelly's temperature and the CSV log are in the repository, and the gains are set from them. The firmware stops any run at 15 minutes, so Jon also decides how to do the 30-minute part.
- **Issue:** none yet

## Done

- OVEN-00: Firmware tests, tool checks and this roadmap run on GitHub for every pull request (Dec 29, 2026)
- OVEN-01: Every abort in the firmware README has a PC test on all three boards, and removing any one of the three newly tested checks makes its scenario fail (Dec 29, 2026)
- OVEN-04: The two display settings in the bench sketch are real code, and the PC test fails when its pins, rotation or display setup differ from the firmware (Dec 29, 2026)
- OVEN-02: The README, firmware README and SECURITY.md match the build guide and v14.0: junctions, terminal map, wire tags, 5 V power, section numbers and supported boards (Dec 29, 2026)
