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

### OVEN-01: Every abort in the firmware README has a PC test

- **Milestone:** M1
- **Needs:** nothing
- **From:** review of Dec 29
- **Why:** The README says the PC test runs every abort. Three have no scenario: "Over max temperature", "Too far above profile" and "Max run time exceeded". All three fired correctly in throwaway scenarios on Dec 29, so this adds tests and changes no firmware.
- **Where:** firmware/host_test/host_test.cpp, firmware/host_test/README.md, README.md (the "27 scenarios" counts)
- **Done when:** `run.sh` has a scenario for each of the three on all three boards, and taking any one of those checks out of `safetyChecks()` makes its scenario fail. For "Over max temperature" the test has to cover both places that raise it.
- **Issue:** none yet

### OVEN-02: The guides agree with each other and with v14.0

- **Milestone:** M1
- **Needs:** nothing
- **From:** review of Dec 29
- **Why:** Some text is left over from earlier versions. The README still counts the KP200 as a way to cut the controller's power (it stopped feeding the display in v13.4), says the hot junction carries 4 wires (the build guide says 5), captions the wiring sheets A1–A15 and D1–D7 (they go to A18 and D9), says the display boards are on order, and says to choose a hole for the probe (the build guide says no drilling). The firmware README sends the lamp test to build guide section 5, which is now the probe. SECURITY.md lists neither the NM-CYD-C5 nor v14.
- **Where:** README.md, firmware/reflow_controller/README.md, SECURITY.md
- **Done when:** each statement above matches docs/BUILD-GUIDE.md and the current files, and every section number and link points at the right section.
- **Issue:** none yet

### OVEN-03: GitHub compiles both sketches for the ESP32-C5

- **Milestone:** M1
- **Needs:** nothing
- **From:** firmware/host_test/README.md ("What it does not check")
- **Why:** The PC test uses stand-ins for the Arduino core and LovyanGFX, so it can't catch a sketch that no longer builds for the real chip. The two READMEs also disagree on the oldest usable core: 3.3.5 in one, 3.3.0 in the other.
- **Where:** .github/workflows/, README.md, firmware/reflow_controller/README.md
- **Done when:** a job of its own builds `reflow_controller` and `bench_test` for the ESP32C5 Dev Module with pinned core and library versions in under 10 minutes, a deliberate mistake makes it fail, and both READMEs name a version that was built.
- **Issue:** none yet

### OVEN-04: The bench sketch can't drift from the real firmware

- **Milestone:** M1
- **Needs:** nothing
- **From:** review of Dec 29
- **Why:** `bench_test.ino` keeps its own copy of the pins and display setup. The pins match `config.h` today, but on line 70 two display settings (`dlen_16bit`, `bus_shared`) sit behind a `//` and never run. LovyanGFX's own defaults are the same values, so it should change nothing on screen.
- **Where:** firmware/bench_test/bench_test.ino, firmware/reflow_controller/config.h, firmware/reflow_controller/board.h, firmware/host_test/run.sh
- **Done when:** the two settings are real code, and `run.sh` fails when a pin or `TFT_ROTATION` in the bench sketch differs from `config.h` for the same board. The screen itself is checked in OVEN-07.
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
