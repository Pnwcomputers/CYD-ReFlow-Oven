# Reflow controller firmware

Touchscreen reflow controller for the CYD reflow oven: profiles, PID control of the SSR, safety aborts, and a heartbeat to the Shelly 1PM Gen4 so the Shelly cuts the oven if this board hangs.

> ⚠️ Not yet run on hardware. It compiles with the real toolchains (NM-CYD-C5: Arduino-ESP32 core 3.3.x and 4.0 with LovyanGFX 1.3.1; CrowPanel: core 3.x with TFT_eSPI 2.5.43), and it runs on a PC against a simulated oven, thermocouple chip and Shelly ([`../host_test/`](../host_test/README.md): 31 scenarios for each board). That tests the build and the logic, not the hardware. The first runs must be on the bench with a lamp as the load ([BUILD-GUIDE](../../docs/BUILD-GUIDE.md) section 7, step 3).

## Files

| File | What it is |
| --- | --- |
| `reflow_controller.ino` | Main sketch: state machine, PID, slow-PWM SSR, safety, UI, Shelly task |
| `config.h` | Board choice, pins, PID gains, safety limits |
| `secrets.example.h` | **Copy to `secrets.h` and edit:** Wi-Fi name, password, Shelly IP. `secrets.h` is git-ignored |
| `profiles.h` | Reflow profiles (Sn63/Pb37, Sn42/Bi58 low-temp, SAC305, 120 °C bake) |
| `types.h` | Structs and enums. Kept out of the `.ino` because the Arduino IDE puts its generated function prototypes above anything defined there |
| `board.h` | Display and touch code for each supported board (LovyanGFX for the NM-CYD-C5, TFT_eSPI for the others) |
| `User_Setup_CrowPanel28.h` | TFT_eSPI setup for the CrowPanel 2.8 (not used by the NM-CYD-C5) |
| `../shelly/reflow_supervisor.js` | Script that runs on the Shelly itself (independent safety layer) |
| `../host_test/` | Runs this sketch on a PC against a simulated oven and Shelly (`./run.sh`) |

## Supported boards

**RockBase NM-CYD-C5 2.8" (default).** ESP32-C5, ST7789 240 × 320, XPT2046 resistive touch. This is what the Amazon "NerdMiner 2.8" 2-pack (B0H11B33ZK) actually ships, and what the enclosure is drawn for from v13.3 on. Pinout and 3D model: [RockBase-lab/NM-CYD-C5](https://github.com/RockBase-lab/NM-CYD-C5). Wiring: [sheet 2 of the wiring diagrams](../../docs/wiring/reflow-wiring-low-voltage.png).

| Connector | Pin | To |
| --- | --- | --- |
| P1 | 3 IO26 | SSR + (`T3`), **active-high** |
| P1 | 4 GND | SSR − (`T4`) |
| P1 | 1 IO4 | MAX6675 SCK |
| P1 | 2 IO8 | not connected (same pin as CN1 pin 3) |
| CN1 | 1 3V3 / 2 IO9 / 3 IO8 / 4 GND | MAX6675 VCC / SO / CS / GND |

Why these pins: the board has only IO4, IO5, IO8, IO9 and IO26 free on connectors. IO26 is the only one on the same connector as a GND that isn't shared with the MAX6675. CN1's IO8/IO9 are also the I2C lines of the on-board AHT20 sensor (with 4.7 k pull-ups); the MAX6675 only drives SO while CS (= SCL) is low, so the AHT20 never sees a START condition. IO26 is a boot-strapping pin, but only when IO28 (BOOT) is low, and the SSR's input loads it low at reset, so the SSR stays off through boot and reset. The pin is driven at full drive strength (40 mA rated, ≥ 2.64 V); the bench test checks that the SSR sees ≥ 3.0 V. No buzzer is wired (the on-board speaker amp shares IO26).

**Elecrow CrowPanel 2.8" ESP32 HMI.** Uncomment `BOARD_CROWPANEL_28` in `config.h`. The board the v12 to v13.2 enclosures were drawn for (holes 78.7 × 47, so it doesn't fit the current front panel, v13.3). SSR active-low on J7 IO32 (J7 pin 2 → `T4`, pin 3 3V3 → `T3`); MAX6675 CS IO21 / SCK IO22 on J6, SO IO16 on J10 pin 1.

**Freenove ESP32-S3 Display 3.5" (FNK0104N), backup option.** Uncomment `BOARD_FREENOVE_S3_35` in `config.h`. It needs a new front panel. Wiring, from Freenove's schematic (only these four lines are free):

| Connector | Pin | To |
| --- | --- | --- |
| P3 Extended IO | 1 3V3 | MAX6675 VCC |
| P3 | 2 GND | MAX6675 GND |
| P3 | 3 IO46 | SSR + (`T3`) |
| P3 | 4 IO45 | MAX6675 CS |
| P2 UART | 1 +5V | **not used, insulate** |
| P2 | 2 GND | SSR − (`T4`) |
| P2 | 3 TXD0 / IO43 | MAX6675 SCK |
| P2 | 4 RXD0 / IO44 | MAX6675 SO |

IO45/IO46 have weak pull-downs at reset, so the SSR stays off through boot. Here the SSR is active-high (pin to GND), as on the NM-CYD-C5 and the opposite of the CrowPanel. Check the pin order against the silkscreen with a meter before wiring.

## Arduino IDE setup

### NM-CYD-C5 (default)
1. Boards Manager: **esp32 by Espressif, version 3.3.13**, the one the Checks workflow compiles with (3.3.0 is the first with this board). Board: **ESP32C5 Dev Module**.
2. Tools: **Flash Size: 16MB**, **Partition Scheme: 16M Flash (3MB APP/9.9MB FATFS)**, **USB CDC On Boot: Disabled**. The sketch is about 1.35 MB, so the default 1.2 MB app partition is too small ("Sketch too big").
3. Library Manager: **LovyanGFX** 1.3.2, also as in the Checks workflow. TFT_eSPI isn't needed for this board: the stock TFT_eSPI doesn't support the ESP32-C5.
4. Copy `secrets.example.h` to `secrets.h` (same folder) and put your Wi-Fi name, password and the Shelly's IP address in it.
5. Plug the USB cable into the **USB-UART** port (the one wired to the CH340), pick its serial port, and upload. If the upload doesn't start, hold BOOT, tap RESET, release BOOT. In the enclosure the board runs from the internal 5 V module (soldered to its S3 / S1 pads); the USB cable through the side-wall slot is only for flashing and the serial log, and it's fine to plug it in with the rocker on.
6. On first boot it runs touch calibration (tap each corner marker). To recalibrate later, hold a finger on the screen while it boots.

### Screen check (NM-CYD-C5)
The first flash of `../bench_test/bench_test.ino` draws red, green and blue bars and "TOP". With the board mounted (CN1 / P1 edge up), "TOP" must be at the top:
* Upside down → `TFT_ROTATION` 3 instead of 1 in `config.h`, then recalibrate touch.
* Red and blue swapped → flip `C5_PANEL_BGR`. Black background shows white → flip `C5_PANEL_INVERT`.
* The bench sketch has its own copy of these three settings at the top; change both.

### CrowPanel 2.8
1. Boards Manager: **esp32 by Espressif, 3.x**. Board: **ESP32 Dev Module**.
2. Library Manager: **TFT_eSPI** (2.5.43 tested by others with this board).
3. Copy `User_Setup_CrowPanel28.h` over `Arduino/libraries/TFT_eSPI/User_Setup.h` (back up the original first).
4. Copy `secrets.example.h` to `secrets.h` (same folder) and put your Wi-Fi name, password and the Shelly's IP address in it. Then upload.
5. On first boot it runs touch calibration (tap the corners). To recalibrate later, hold a finger on the screen while it boots.
6. If the image is upside down, change `TFT_ROTATION` in `config.h` (1 or 3) and recalibrate.

### Freenove 3.5"
1. Boards Manager: **esp32 3.2.0** (the version Freenove's tutorial specifies). Board: **ESP32S3 Dev Module**.
2. Tools: **USB CDC On Boot: Enabled**, **PSRAM: OPI PSRAM**, Flash Size 16MB.
3. Install Freenove's TFT_eSPI build from their repo (`Libraries/FNK0104N/TFT_eSPI_v2.5.43.zip`, Sketch > Include Library > Add .ZIP), not the stock one. It contains the ST77922 display and touch drivers.
4. In `config.h`, select `BOARD_FREENOVE_S3_35`. Copy `secrets.example.h` to `secrets.h` and set Wi-Fi and Shelly there. Upload.

## How a run works

1. Pick a profile with `<` `>` and press **START**.
2. **Arming (about 5 s, SSR off):** the thermocouple must be reading and the oven must be below 60 °C. The Shelly must close its relay (`Switch.Set ... toggle_after=30`). Then the stuck-SSR check: with the relay closed and the SSR off for 5 s, the Shelly must read less than 40 W. If the Shelly doesn't answer within 15 s, the run aborts.
3. **Running:** the PID chases the profile 15 s ahead (the oven lags), and the SSR is switched with a 2 s slow-PWM window. The board re-arms the Shelly every 15 s; if the board hangs or resets, the Shelly opens its relay 30 s later on its own.
   * Whenever the oven is more than 10 °C behind the profile, the profile clock **holds** so the oven can catch up. A weak oven then stretches the profile instead of missing the peak.
4. **Cooling:** heating stops, the Shelly relay is opened, and the screen says to open the door slowly. Done below 50 °C.

The serial port (115200) logs CSV lines `t_s,setpoint_c,temp_c,duty_pct,ssr,mode`. Paste them into a spreadsheet to tune. Serial commands: `g` start, `x` abort.

## The Shelly link

The Shelly calls run in their own task (on the other CPU core on the CrowPanel and Freenove; on the single-core ESP32-C5 the two tasks share the core in 1 ms slices), so a slow network call never delays the SSR.

* **Heartbeat.** Every 15 s: `Switch.GetStatus`, then `Switch.Set on=true toggle_after=30`. A failed call is retried every 2 s. A Wi-Fi dropout of a few seconds does not end the run; 25 s without a successful call does ("Lost contact with Shelly"), which is before the Shelly's own 30 s timeout.
* **The relay is closed once per run.** After that the board only keeps a closed relay closed. If the status call shows the relay open (the Shelly's power, current or temperature limit, the supervisor script, the timeout, or someone in the app), the board leaves it open and aborts with "Shelly opened its relay".
* **Stuck-SSR check.** SSRs fail shorted, and then only the Shelly relay switches the oven. The board checks before every run, and again at any heartbeat that finds the SSR off for 5 s or more: power above `SSR_STUCK_POWER_W` (40 W) with the SSR off aborts with "SSR stuck on: replace it". If a healthy SSR is ever flagged, look at the Shelly's power reading in its web page with the oven idle, and raise `SSR_CHECK_SETTLE_MS` or `SSR_STUCK_POWER_W` in `config.h`.
* **Each task watches the other.** If the control loop stops running for 5 s, the Shelly task releases the SSR pin, opens the relay and stops the heartbeat ("Controller stalled").
* **Run state.** The board writes `reflow_active` to the Shelly's KVS store for the supervisor script, which counts each `true` for one run only.
* If the Shelly's answer can't be read (a firmware change on its side, say), the serial log prints `# Shelly status not understood` once, and the relay and stuck-SSR checks are skipped. The run still works; the heartbeat, the script and the other aborts still apply.

`SHELLY_REQUIRED false` in `config.h` lets a run start without the Shelly. Use it only for the no-mains bench test below.

## Safety aborts (any one ends the run, SSR off, Shelly off)

| On screen | Cause |
| --- | --- |
| Thermocouple not reading | Probe open, unplugged, or a data wire fault (4 bad reads in a row, about 1 s) |
| Oven too hot to start | Above 60 °C at START (`START_MAX_C`) |
| Over max temperature | Above 260 °C |
| Too far above profile | More than 30 °C above the profile |
| No temp rise: check probe | SSR above 80 % for 60 s with less than 5 °C rise: probe fell out, element failed, or the oven's own thermostat is limiting |
| Max run time exceeded | Run longer than 15 min |
| Shelly not reachable | No answer within 15 s of START |
| Lost contact with Shelly | No heartbeat got through for 25 s |
| Shelly opened its relay | See "The Shelly link" |
| SSR stuck on: replace it | See "The Shelly link" |
| Controller stalled | The control loop stopped for 5 s |
| Stopped by user / Stopped from serial | STOP button, or `x` on serial |

Plus, independent of this board:
* **Shelly script** (`../shelly/reflow_supervisor.js`): relay on longer than 15 min, Shelly above 70 °C, or oven drawing more than 40 W while the controller says it's idle. After a trip it holds the relay open for 5 minutes.
* **Shelly settings:** power-on default off, 1400 W power limit, 11 A current limit.
* **Oven thermostat** left in circuit at maximum.

## Test order

0. On a PC, any time the firmware changes: `../host_test/run.sh` (needs g++; a few seconds).
1. Flash `firmware/bench_test/bench_test.ino` first and do the build guide's bench checks (section 3).
2. Flash this sketch with `SHELLY_REQUIRED false`, the SSR wired, and no mains: press START and watch the SSR LED pulse and the CSV output. Pull the thermocouple plug: it must abort.
3. Set up the Shelly and its script (BUILD-GUIDE section 6, step 2), set `SHELLY_REQUIRED true`, and repeat with the incandescent lamp in the oven socket (section 7, step 3). This is the first time the sketch talks to the real Shelly. In the serial log, look for `# SSR off, Shelly reads 0.0 W` (or a watt or two) before `# running`, and no `Shelly status not understood` line.
4. First oven run: an empty oven with the probe in the middle, using the low-temp or bake profile. Watch the whole time.

## Tuning

The PID starting values are guesses for a 1150 W toaster oven. Do an empty run, look at the CSV:
* Lags behind on the ramps and the clock holds a lot → raise `SETPOINT_LOOKAHEAD_S` (20 to 30) or `PID_KP`.
* Overshoots the peak or the bake temperature → lower `PID_KP` or raise `PID_KD`.
* Sits a few degrees under a plateau → raise `PID_KI` a little.

The P and D terms work on the setpoint 15 s ahead; the I term works on the real error, so it settles the plateaus without winding up during the ramps. On the model oven in the PC test the bake profile overshoots by about 7 °C and the reflow profiles peak 0 to 5 °C under. A real oven will differ.

The TO1313SBD's own thermostat tops out around 232 °C. SAC305's 245 °C peak may not be reachable, so leaded or low-temp paste is the safer choice.
