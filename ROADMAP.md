# Roadmap

A touchscreen reflow controller for a toaster oven, in its own printed box, for people who solder surface-mount boards and are comfortable with mains wiring.

Last checked against the code: Dec 29, 2026. The next steps, in order, are in [TODO.md](TODO.md).

## Where it stands

**Works, with proof:**

- The firmware's logic in the PC simulator: 31 scenarios on each of the three supported boards, plus 15 tests of the Shelly script. Run on Dec 29, 2026 with `firmware/host_test/run.sh`; the Checks workflow repeats it on every pull request.
- The v14.0 enclosure in CAD and in PrusaSlicer only: [docs/VERIFY-v14_0.txt](docs/VERIFY-v14_0.txt) and [docs/AUDIT-v14_0.md](docs/AUDIT-v14_0.md) (Dec 27, 2026).

**Not proven yet:**

- Everything on real hardware. The firmware has never run on a board, with a real Shelly or with an oven.
- The v14.0 bottom and clamps are not printed. A lid and a front panel are, but their versions are still to be confirmed.
- The oven's load path (Shelly to SSR to oven socket) is not wired.
- The README says the sketch compiles with the real ESP32 toolchains and that the inlet, Shelly and KP200 branch was energized on an earlier build. The repository holds no log or dated test record for either.
- The PID gains and the simulated oven are starting guesses, not measurements.

## Milestones

### M1: The software and the instructions check themselves

A change that breaks the firmware's logic, or a guide that contradicts the build, gets caught before anyone solders or flashes.

- **Status:** in progress
- **Done when:** the Checks workflow tests every abort in the firmware README's table and compiles the sketches for the ESP32-C5, and the README, build guide and firmware README agree with each other.

### M2: The controller works on the bench, without mains

The box is printed, the parts fit, and the display, touch, thermocouple and SSR drive work on USB power.

- **Status:** not started
- **Done when:** build guide section 3 and section 7, steps 1 and 2, are filled in with Jon's readings and dates.

### M3: The whole safety chain works with a lamp

The box is wired for mains and switches a lamp instead of the oven, with the real Shelly.

- **Status:** not started
- **Done when:** build guide section 6 and section 7, step 3, pass on the real box and Jon's results are in the repository.

### M4: The first real reflow run

The oven follows a profile, supervised, and the settings come from its own measurements.

- **Status:** not started
- **Done when:** a supervised empty-oven run completes, its CSV log is in the repository, and the PID gains are set from it.

## Later

Ideas with no order yet. Nobody starts these until they move into a milestone.

- A second thermocouple, on the board being soldered (docs/DESIGN-REVIEW-2026-10.md, control section)
- A small script that reads a run's CSV log and reports lag, overshoot and peak, to make tuning quicker (proposal)
