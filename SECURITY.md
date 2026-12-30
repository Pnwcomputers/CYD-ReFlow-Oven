# Security and Safety Policy

This project controls a toaster oven on mains AC. The ESP32 firmware drives a solid state relay, and a Shelly 1PM Gen4 on the same Wi-Fi network acts as an independent cutoff. A flaw that lets the heater turn on, stay on, or ignore a safety abort is a fire and shock risk, so please report security and safety-critical problems privately.

## Supported versions

There are no tagged releases yet.

| Version | Supported |
| --- | --- |
| `main` branch: v14.0 enclosure (with the v13.2 lid and v13.3 front panel) and current firmware | Yes |
| Files in the `legacy-*` folders and older commits | No |
| Forks, modified firmware or different wiring | No |

## How to report

Email **pnwcomputers@pm.me** with the subject `Security: CYD-ReFlow-Oven - <short summary>`.

Please do not open a public issue for a problem that someone could use to turn on a heater remotely or defeat a safety cutoff until it has been fixed.

This project is maintained by one person at Pacific Northwest Computers. Reports are read and handled as quickly as possible, but there is no guaranteed response time.

**If you have an oven that is overheating, smoking or won't turn off, unplug it first.** This email is not an emergency line.

### What to include

- The commit you used and the board (NM-CYD-C5, CrowPanel 2.8 or Freenove ESP32-S3 3.5)
- Which part: `firmware/reflow_controller`, `firmware/shelly/reflow_supervisor.js`, the wiring sheets, or the enclosure files
- Steps to reproduce, ideally with the PC host tests in `firmware/host_test/` or on the bench with the oven load disconnected
- Shelly firmware version, if relevant

Please do not send your `secrets.h`, Wi-Fi password, or your network's addresses.

## In scope

- Any way to switch the oven load on, or keep it on, from the network without using the touchscreen
- Firmware or Shelly-script paths that skip an abort (over-temperature, run limit, lost heartbeat, open thermocouple, stuck SSR) or leave the SSR driven after an abort or reset
- The Shelly supervisor failing to open the relay or to enforce its lockout
- Credentials ending up in the repository, logs or the display
- Wiring sheets or enclosure files that would put mains next to low-voltage parts or remove the separation the design relies on

## Known design limits

- The controller talks to the Shelly over plain HTTP and does not send a password, so the current firmware needs the Shelly's own authentication left off. That means any device on the same network can send the Shelly commands. Keep the oven, controller and Shelly on a trusted network or VLAN. Reports that show a concrete way to make this safer are welcome.

## Out of scope

- Bugs in ESP32 Arduino core, LovyanGFX, TFT_eSPI, Shelly firmware or other third-party code. Please report those to their maintainers.
- Builds that change the parts, wiring or safety chain from what the repository documents
- Print quality, fit and non-safety firmware bugs. Please use [Issues](https://github.com/Pnwcomputers/CYD-ReFlow-Oven/issues) for those.

## Disclosure

Please give a reasonable chance to release a fix before sharing details publicly. Reporters are credited unless they prefer not to be.
