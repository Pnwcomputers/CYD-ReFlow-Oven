# Build Guide — v13.7

Build one controller from the v13.7 design (the compact 184 × 140 × 83 mm enclosure): what to buy, what to print, what order to do it in, and what to check at each step.

> **v13.7: nothing needs drilling, and no part is held by a tie or left loose.** Fourteen small add-on parts hold the MAX6675, heatsink, Shelly, 5 V module, Wagos, the DROK meter's CT and the probe lead. **They fit the v13.4 bottom as printed**: they lock onto its wire anchors, lid-screw bosses and pocket walls, and screw to each other. Every size that was not measured has adjustment built in. It has passed the CAD checks and a slicer run; none of it has been printed or assembled yet.
>
> **Don't print the v13.5 or v13.6 add-on kits.** They needed holes drilled in the floor. This kit replaces both.

> **v13.3: the display board is an NM-CYD-C5, not the Elecrow CrowPanel.** The "NerdMiner 2.8" pack (B0H11B33ZK) shipped RockBase's NM-CYD-C5 (ESP32-C5, CYD footprint). The enclosure is now drawn from RockBase's own 3D model: front panel, bottom shell (USB-C slot) and display coupon changed, the lid did not. The wiring, firmware pins and bench steps below are for this board's CN1 and P1 connectors (1.25 mm, 4-pin). The SSR is now driven **active-high** from IO26.

> **v13.4: the display is powered inside the box.** A sealed Mean Well IRM-05-5 5 V module sits on a cradle on the mains floor under the KP200, fed from the HOT and NEUTRAL junctions. Its 5 V pair is soldered to the board's 5 V / GND test pads (S3 / S1), because the board's USB-C ports and its P5 power connector all face the side wall. The KP200 and its USB adapter no longer power the display; the USB-C slot is for flashing only.

**Wiring sheets** (in [`docs/wiring/`](wiring/), also as one [printable PDF](wiring/reflow-wiring-all-sheets.pdf)):

1. [AC mains](wiring/reflow-wiring-ac-mains.png): every mains wire, tagged A1–A18.
2. [Low-voltage and signals](wiring/reflow-wiring-low-voltage.png): display, MAX6675, SSR drive, 5 V power, USB, Wi-Fi link, tagged D1–D9.
3. [Layout and clearances](wiring/reflow-layout-clearances.png): where each part sits, to scale, and how to get at it.

Background and the reasons behind each choice are in the [README](../README.md) and [design review](DESIGN-REVIEW-2026-10.md).

> ⚠️ Mains wiring. Work with the inlet cord unplugged, and meter before every first power-up.

**Directions in this guide** are as you stand at the front panel, facing the display. The display is on your left and the heatsink's intake slots are on your right. The *right side wall* carries the oven socket, the *left side wall* the USB-C slot and the thermocouple hole, and the *rear wall* the inlet. (Before v13.0 this guide used the CAD model's directions, which are the mirror image.)

## 1. Parts

Everything needed to build one from scratch. Product links for the main parts are in the [README's bill of materials](../README.md). (For the reference build all of it is on hand as of 2026-11.)

| Qty | Part | Notes |
| ---: | --- | --- |
| 1 | RockBase NM-CYD-C5 2.8" (ESP32-C5) | What the Amazon "NerdMiner 2.8" 2-pack (B0H11B33ZK) ships. PCB 86 × 50 mm, 4 × M3 holes 78 × 42 mm apart, two USB-C ports on one short edge, 1.25 mm 4-pin connectors CN1 and P1 on a long edge. Model and pinout: [RockBase-lab/NM-CYD-C5](https://github.com/RockBase-lab/NM-CYD-C5). Up to v13.2 this guide assumed the Elecrow CrowPanel 2.8, whose holes are 78.7 × 47 |
| 1 | Black & Decker TO1313SBD toaster oven | 1150 W, 9.6 A |
| 1 | FILSHU C14 inlet module, 15 A, fused rocker, 14 AWG leads | Snaps into the rear wall |
| 1 | FILSHU NEMA 5-15R panel socket, 15 A, 14 AWG leads | Snaps into the right side wall |
| 1 | Shelly 1PM Gen4 | EU `S4SW-001P16EU` in the reference build (supply range 110–240 V~). The US version is sold as "Shelly 1PM Gen4 UL-Certified" |
| 1 | Inkbird SSR-40DA + aluminium heatsink | Input 3–32 VDC |
| 1 | MAX6675 module + K-type thermocouple probe | |
| 1 | KP200 smart outlet | Always-live accessory outlet in the lid |
| 1 | **Mean Well IRM-05-5** 5 V / 1 A sealed AC-DC module (Amazon: "Mean Well IRM-05-5") | Powers the display from inside the box. 45.7 × 25.4 × 21.5 mm, PCB pins: you solder four wires to it |
| 1 | WAGO 221-413 (3-port) | Neutral splice for the meter and the 5 V module (the 5-port neutral is full) |
| ~30 cm each | 22–24 AWG stranded wire, red and black | 5 V module → board's 5 V / GND pads |
| 2 | 1.25 mm 4-pin ("Micro JST MX1.25" / "JST 1.25") to female DuPont cable, ≥ 20 cm | One for CN1, one for P1. CYD boards usually come with one or two; otherwise Amazon search "JST 1.25 4 pin to dupont". **Grove (HY2.0, 2.0 mm) cables do not fit** this board |
| 1 | NEMA 5-15P → C13 cord, **14 AWG SJT, 15 A** | Not a PC cord (those are typically 18 AWG / 10 A) |
| 1 | 15 A, 5 × 20 mm, **ceramic, time-delay** fuse | For the inlet's holder |
| 1 m each | 14 AWG stranded hook-up wire, UL 1015 (600 V, 105 °C): black, white, green | Internal AC wiring |
| 3 | WAGO 221-415 (5-conductor) | Hot, neutral and ground junctions. 24–12 AWG, UL 486C 600 V / 20 A, strip 11 mm. HOT and NEUTRAL each carry 5 wires since the 5 V module was added (see the terminal map) |
| 1 | DROK AC multimeter 50–300 V / 100 A with split-core CT | Amazon B0B3WVG2V9. Snaps into the lid |
| ~0.8 m each | 18 AWG hook-up wire, 600 V: black, white | Meter voltage leads, the 5 V module's AC leads and the neutral jumper (14 AWG also works for the meter if its terminals take it) |
| 1 | 14 AWG ring terminal sized for a heatsink screw | Heatsink ground bond. Measure the screw first |
| ~25 cm | Heat-shrink tubing rated 600 V, to fit over the 2 SSR wires of the P1 cable and, separately, the 5 V pair | Sleeves the SSR control cable through the mains bay; check the rating printed on the tubing |
| small | Heat-shrink for the unused DuPont end and the solder joints | P1 pin 2 (IO8, already used through CN1); the 5 V module's four pins |
| — | No heat-set inserts | Every screw threads straight into a pilot hole in the plastic (M3: 2.7 mm; KP200: 2.8 mm). Drive each one in by hand, snug and no tighter: ASA threads strip if overtightened. To refit a screw, turn it backwards until it drops into its old thread before tightening |
| 8 | M3 × 10 countersunk | Lid: 3 mm lid + about 7 mm of thread in the boss (holes are 10 mm deep). M3 × 8 also works (5 mm of thread); M3 × 6 is too short |
| 6 | M3 × 10 countersunk | Front panel: 3 mm panel + 7 mm of thread in the post (holes are 8 mm deep). M3 × 8 also works (5 mm) |
| 11 | M3 × 10 countersunk | The add-ons: CT jaw 1, CT key 1, Wago rack to side bracket 1, heatsink bar 2, Shelly retainers 2, 5 V clamp 2, MAX6675 adapter 1, probe lead clamp 1. With the lid and front panel that makes 25 in all |
| 2 | M3 × 16 countersunk | CT bar into its post and jaw. The length covers the whole range of CT hole heights; M3 × 10 and × 12 are too short |
| 5 | M3 × 6 pan head | 4 hold the display board to its standoffs: 1.6 mm PCB + 4.4 mm of thread (holes are 5.5 mm deep). M3 × 5 also works (3.4 mm). Not longer than 6 mm. 1 holds the MAX6675 board to its adapter |
| 1 + 2 | M6 steel nut (if your probe came without one) and two M6 steel washers, 18 mm or wider | Clamp the probe to the oven's wire rack (section 5) |
| 2 | #6-32 × 1/2" (or M3 × 12) pan head | KP200 to the lid: threads through the lid and its 7 mm boss. 3/8" to 5/8" all work; **not longer than 5/8" (16 mm)**: the front screw's tip would reach the display pocket's sloped wall. Don't use long wall-box screws |
| 4 | Self-adhesive rubber feet, ≤ 12 mm diameter | Recesses are 12 mm, 0.8 mm deep |
| 1–2 | Small cable ties, about 2.5 mm wide | For bundling loose wires only, at the slot in the 5 V post. No component and no lead that leaves the box is held by one |
| 1 | Incandescent lamp in a plug-in holder | Test load for section 6, in place of the oven |
| ~1 kg | ASA filament | Bottom shell, front panel, lid, coupons |

## 2. Print

All files are in `STL/` and `3MF/`, already oriented. No supports. ASA, ≥ 3 perimeters, 30–40 % gyroid.

1. **Coupons first:** `3MF/reflow-v12_0-coupons.3mf` (oven-socket and inlet coupons; ignore its CrowPanel coupon, which had insert pockets) and `3MF/reflow-v13_3-display-coupon.3mf` (the NM-CYD-C5 coupon: the front panel's display area 1:1, about 20 minutes). The v13.2 CrowPanel coupon does not fit this board. Oven-socket and inlet coupons you have already printed still count.
   * Oven-socket coupon: find the cell the socket snaps into firmly (rows: 24.5 / 24.75 / 25.0 mm cut, dimples on the left edge; columns: 2.0 / 2.5 / 3.0 mm panel, dimples on the top edge). If it isn't the centre cell (24.75 / 2.5), set `os_cut` / `os_panel_t` in the SCAD and re-export the bottom shell.
   * Inlet coupon: the FILSHU inlet snaps in.
   * Display coupon: screw the bare board on with 4 × M3 × 6, connector edge (CN1, P1, microSD) away from the notched edge. All four screws must go in without forcing the board, the picture must fill the window, and the glass must not touch the plastic.
   * **Pilot-hole coupon** (`3MF/reflow-v13_2-pilot-hole-coupon.3mf`, new in v13.2, a 10-minute print): five bosses like the lid-screw bosses, with 10 mm deep pilot holes of 2.5 / 2.6 / 2.7 / 2.8 / 2.9 mm (1–5 dimples). Drive an M3 screw into each. The model uses 2.7 for every M3 hole and 2.8 for the KP200. If the 2.7 hole is so tight the boss bulges, or so loose the screw doesn't bite, tell me which hole felt right and I'll re-export the parts at that size.
   * **DROK meter coupon** (`3MF/reflow-v12_1-drok-meter-coupon.3mf`, dimpled side up as exported): six cutouts. Columns are the cutout size (1, 2, 3 dimples on the bottom edge: 45.2 × 73.6, 45.6 × 74.0, 46.0 × 74.4 mm). The row with 1 dimple on its left edge is thinned to 2.0 mm around the hole; the row with 2 dimples is the full 3.0 mm lid thickness. Push the meter in from the smooth side. The lid is modelled on the middle cell of the 3.0 mm row. If another cell holds it better, set `drok_cut_w`, `drok_cut_l` and `drok_panel_t` near the top of the SCAD file to that cell's values and re-export the lid (`part = "lid"`).
2. **Main parts:** `reflow-v13_4-bottom.stl` (floor down), `reflow-v13_3-front-panel.stl` (outer face down, as exported), `reflow-v13_2-lid.stl` (outer face down, pre-mirrored: don't mirror it in the slicer). Print the pilot-hole coupon before them. They are 184 mm wide, so a normal brim fits on the 256 mm plate.
   * **Already have a v13.4 bottom? Use it exactly as it is.**
3. **Add-on kit:** `3MF/reflow-v13_7-addon-kit.3mf`, all fourteen parts on one plate, already oriented (about 70 cm³). The same parts are in `STL/` as `reflow-v13_7-addon-*.stl`. **Turn on a 4 mm brim:** the side bracket, the CT jaw and the probe clamp's base stand on small feet and can come loose without it.
   * The model is checked not to need supports, including against Bambu Studio's "floating cantilever" rule. If the slicer still shows a support warning on one of these files, don't print it with the warning: note which part and where.
   * The pocket wall in the bottom shell leans at 45° and the lid bosses hang from the walls on 45° undersides. Both print as they are.

## 3. Bench checks before building in (USB power only, no mains)

The 5 V module isn't needed for these: the board runs from the USB cable on the bench.

1. Check the connector labels on the back of the board: `CN1` and `P1` on the long edge, `P5` beside the USB-C ports. If yours is labelled differently, stop and compare it with the low-voltage map in section 4 before wiring anything.
2. Meter CN1 pin 1 → pin 4: **3.3 V**. (Pin 1 is the pin nearest the marked end of the connector; check against RockBase's pinout in the repo README.)
3. Flash `firmware/bench_test/bench_test.ino` (Arduino IDE settings in the [firmware README](../firmware/reflow_controller/README.md): board "ESP32C5 Dev Module", USB CDC On Boot disabled, LovyanGFX installed; plug into the **USB-UART** port, 115200 baud).
   * The screen shows red, green and blue bars with "TOP" at the edge nearest CN1 / P1. If it is upside down, set `TFT_ROTATION` to 3 in `config.h` (and in the bench sketch). If red shows blue, flip `C5_PANEL_BGR`; if black shows white, flip `C5_PANEL_INVERT`. Touching the screen draws dots (uncalibrated: it only shows that touch answers).
   * With P1 pin 3 and pin 4 wired to the SSR's `T3` / `T4` and the MAX6675 wired per the table below:
   * `s` → "IO26 reads 0" (released).
   * `1` → SSR LED on for 3 s. Meter `T3`–`T4` while it is on: **≥ 3.0 V** (the SSR's minimum). If it reads under 3.0 V, stop: the SSR needs a transistor driver from the 5 V pin of P5 instead.
   * Press RESET and power-cycle a few times: the SSR LED must stay **off**.
   * `t` → temperature stream: room temperature, rising when you hold the probe tip.
4. Fit the bare board to the display coupon (4 × M3 × 6 pan head straight into the standoffs, CN1 / P1 edge away from the notched edge). The whole active area shows, the glass doesn't touch the plastic (designed gap 0.6 mm), and touch works at the edges.
5. Hold your USB-C cable's plug body against the size of the slot in the left side wall (15 × 9 mm): it must pass.

The bench sketch and the reflow firmware were compiled with the real ESP32-C5 toolchain (Arduino core 3.3 and 4.0, LovyanGFX 1.3.1) without errors or warnings. Neither has run on a board yet: the screen orientation, the colours and the SSR drive voltage are what this bench check confirms.

## 4. Assemble

1. **Before any wiring**, with the box empty. There are no inserts: every hole is a pilot hole the screw cuts its own thread into. If one has stringing in it, turn an M3 screw through it by hand.
   * **Wago rack** first, into the rear left corner: lower it to the floor about 10 mm toward the inlet cutout, then slide it to the side wall. Its two uprights end under the two lid-screw bosses.
   * **Side bracket** next: lower it straight down between the rack and the display pocket's wall, so its arm lies on the rack's foot. One M3 × 10 through the arm into the foot. The two now lock each other in.
   * **5 V post:** lower it about 4 mm to the heatsink side of the wire anchor beside the pocket wall, then slide it toward the 5 V module's cradle, so its tongue goes into the anchor. The 5 V clamp locks it later.
2. **Lid:**
   * On the outer face, inside the two shallow recesses beside the KP200 window, the four holes are closed by a paper-thin printed skin (it lets the recess roof print cleanly without supports). Push a small screwdriver through each one.
   * Fit the KP200 into its window and screw it down with the two #6-32 × 1/2" screws (or M3 × 12), straight into the lid's holes; not longer than 5/8".
   * Snap the DROK meter in from above (the outside face). Its long side runs left-to-right; turn it so the digits are upright from the front.
3. **Display:**
   * If the acrylic case is fitted, take it off; it isn't used.
   * **5 V leads (D8 / D9):** cut a red and a black 22–24 AWG wire about 30 cm long. On the back of the board, find the three large round gold pads in the power area marked `S3`, `S1`, `S2` (S3 is nearest the USB-C ports). Solder **red to `S3` (5 V)** and **black to `S1` (GND)**; leave `S2` (3.3 V) alone. Lay both wires flat along the board toward the P1 end and hold them with a strip of Kapton or electrical tape (or a dab of hot glue) a few millimetres from the pads, so a tug can't lift a pad. Meter `S3` to `S1` afterwards: it must not read a short.
   * Screw the board to the front panel with its CN1 / P1 / microSD edge toward the panel's **top** edge and the two USB-C ports toward the left side wall (as you face the front). The microSD card can't be reached once the panel is fitted, so insert one first if you want it.
   * Plug the two 1.25 mm cables into CN1 and P1 now; they face up into the cable space above the board and are harder to reach later. The plugs are small and latch lightly: push each fully home.
4. **SSR on the bench:**
   * Mount the SSR on the heatsink so that, once installed, **`T1`/`T2` are at the end toward the oven-socket side wall** (your right), and `T3`/`T4` are at the end toward the display pocket.
   * Land the two AC wires on `T1` and `T2`: stranded, twisted, **not tinned**, fully under the clamp plates. Leave them long enough to reach the Shelly `O` and the socket.
   * Pre-form the two AC wires' bends toward the rear: the channel between the SSR's end and the side wall is 13 mm wide.
   * Fit the ring terminal and green wire under a heatsink screw.
5. **Bottom shell:**
   * **CT mount** before the heatsink and the inlet: see step 6, "CT clamp".
   * Heatsink into its fence (fins front-to-back, SSR facing the rear wall). Stand the **heatsink frame** in the gap in front of it, hooks forward, lay the **bar** over the heatsink's front edge and screw it to the frame (2 × M3 × 10 countersunk). When the front panel goes on, the frame's two hooks enter its 2nd and 10th intake slots and lock it. While the panel is off, the frame is not locked: don't tip the box.
   * Shelly: land its wires first, on the bench, as with the SSR: `L`, `N` and `O` in 14 AWG, each long enough to reach the Wagos and SSR `T1` (see the terminal map). Then drop it into its pocket on the left side wall, behind the display pocket, **screw heads facing into the box and wire entries up**. The pocket leaves under a millimetre between its back and the side wall, so its terminals can't be reached with it turned the other way. Screw a **Shelly retainer** over each end into the side bracket (2 × M3 × 10 countersunk, from above). Each finger rests on the solid red corner beside the grey terminal block, about 3 mm wide. The screw slots move 1 mm each way, so set the fingers clear of the first and last wire before tightening.
   * Inlet into the rear wall and socket into the right side wall (both snap in).
   * **5 V module (Mean Well IRM-05-5)**, on the bench first: the pin names are printed on its label. Solder an 18 AWG black wire to `AC/L` and an 18 AWG white wire to `AC/N`, each long enough to reach the Wagos (about 20 cm). Solder the other ends of the board's red and black 5 V leads (D8 / D9, about 30 cm, already on the board) to `+V` (red) and `−V` (black) later, once the panel is in; for now leave `+V` / `−V` bare and tape them. Slide heat-shrink over **every** joint so no metal shows, and shrink it. Stand the module on its long side on the two 3 mm rails on the mains floor (under where the KP200 will hang, against the display pocket's wall), between the two end stops, **pins facing the inlet (rear wall)** and the `AC` pins at the end toward the Shelly. Lower the **5 V clamp** over it, one tongue in front and one behind, clear of the pins, and screw it to the post and the side bracket (2 × M3 × 10 countersunk).
   * **MAX6675:** lower the **adapter** over the 24 mm stand in the display pocket from the front, until it rests on the stand, and lock it with one M3 × 10 countersunk through its front strap into the stand's tie tunnel. Stand the board upright on the adapter between the lips, **parts facing the front panel, green terminal block toward the left side wall**, and put one M3 × 6 pan head through its centre hole. Every screw, the two terminal screws included, faces you while the front panel is off. The plugs go on the header at the other end.
     * The screw goes into a slot, not a round hole, so it bites wherever your board's hole ends up: from 12.5 to 20 mm from the terminal end (17.5 is the estimate from the photo). Boards up to 16 mm wide fit.
6. **AC wiring:** follow [sheet 1](wiring/reflow-wiring-ac-mains.png) and the terminal map below.
   * **Wagos:** wire them, then push each one straight down into its own bay of the rack, wire entries up, until it clicks under the lip: three 221-415 side by side, the 221-413 in front. To take one out, flex the lip back with a small screwdriver and pull it up.
   * **CT clamp**, before the heatsink goes in. It goes around the Shelly `O` → SSR `T1` wire only (A14). That wire carries exactly the oven's current and runs straight past the mount.
     * **Check your CT first.** The drawings give 30 mm wide, 46.5 mm tall, 15 mm hole. Measure: (1) its depth along the wire: 25 to 42 mm fits (published drawings say 31 and 40.6); (2) from its bottom face to the lowest point of the hole: 17.5 to 24 mm fits (20.8 expected); (3) its total height: up to 49 mm fits. If one is outside, stop and tell me the number.
     * On the bench: start the jaw's M3 × 10 up through the slot in the base. Stand the open CT on the base against the tall post, hinge to one side, its own two leads out through the notch under the post. Lay the **bar** through the CT, flat side up, and start its two M3 × 16 screws into the post and the jaw. Push the jaw against the CT and tighten its screw from below, then snug the two bar screws until the CT can't move. Stop there; more only bends the bar.
     * Lay A14 on top of the bar and close the CT until it latches. Lower the whole mount in about 6 mm forward of its place, between the oven socket and the inlet cutout, and slide it back: its two tongues go into the two wire anchors on the floor. Then push the **key** in from the inlet side behind the second anchor and fix it from above with one M3 × 10. The mount can't move any more. To take the CT out later, undo only the two bar screws, open the CT and lift it off.
   * **5 V module:** its `AC/L` lead goes into the HOT Wago's fifth port. Its `AC/N` lead and the meter's neutral go into a 3-port WAGO 221-413, fed by a short 18 AWG jumper from the NEUTRAL Wago's fifth port (the NEUTRAL 5-port is full: inlet, Shelly, KP200, socket, jumper).
   * **Inlet and KP200 wires:** the inlet's leads run forward under the KP200's body (32 mm of height there). The slot in the 5 V post, in the channel between the heatsink and the KP200, takes a small tie that keeps the KP200's and the Shelly's wires together.
   * **Meter leads:** land the two voltage leads and the CT pair on the meter's rear terminals as labelled on the meter. Leave about 150 mm of slack on these and on the KP200 wires, so the lid can be laid on its back beside the box while still wired. Route them down behind the SSR, away from the heatsink and the vent slots.
7. **Low-voltage wiring** ([sheet 2](wiring/reflow-wiring-low-voltage.png)):
   * From the P1 cable, take the pin 3 (IO26) and pin 4 (GND) wires. Cut off their DuPont ends, slide the 600 V heat-shrink over both, thread them through the slot in the display pocket's rear wall (at the heatsink end of the pocket, 9 mm above the floor), and land IO26 (P1 pin 3) on `T3` (+) and GND (P1 pin 4) on `T4` (−). The heat-shrink covers the pair from the slot to the SSR. These wires are thin (about 28 AWG): strip 6 mm, fold the end double before clamping, or crimp a ferrule.
   * **5 V pair (D8 red, D9 black):** slide 600 V heat-shrink over the pair, pass it from the display pocket through the same slot as the SSR pair into the mains bay, and solder red to the module's `+V` and black to `−V`. Heat-shrink both joints and shrink the 600 V sleeve so it covers the pair from the slot to the module. Bundle the pair to the 5 V post with a small tie so it can't be snagged.
   * P1 pin 1 (IO4) goes to the MAX6675 SCK. Insulate the unused P1 pin 2 end.
   * Route the CN1 cable and the P1 pin 1 wire to the MAX6675. Pass the thermocouple through the hole in the left side wall, land it in the module's screw terminals from the front, and clamp its lead just inside the hole: slide the **probe clamp's base** onto the floor anchor from the front so its tongue goes into the anchor, lay the lead in the groove, stand the **top** behind the anchor and tighten its one M3 × 10 until the lead can't slide (lean the screwdriver slightly toward you). It takes leads 3 to 5 mm thick. Leave a little slack between the clamp and the terminals. A pull on the lead from outside then stops at the clamp.
8. **Close up:**
   * Front panel on (6 × M3 × 10 countersunk).
   * Lid on (8 × M3 × 10 countersunk; every screw is outside the KP200's faceplate). Lower it straight down: its front bead drops over the panel's chamfered top edge, its L-shaped rib over the heatsink, and its front rib into the top of the display pocket behind the board. Check that the meter's leads fold down behind the SSR and nothing is pinched: the meter body ends 7.5 mm above the SSR.
   * No external cable is needed: the display runs from the 5 V module whenever the rocker is on. The USB-C slot in the left side wall is only for flashing and the serial log.

### AC terminal map

| From | To |
| --- | --- |
| Inlet hot (fused, switched) | WAGO 221-415 **HOT** |
| HOT Wago | Shelly `L`; KP200 **Line**; DROK meter **L** (18 AWG); 5 V module `AC/L` (18 AWG) |
| Inlet neutral | WAGO 221-415 **NEUTRAL** |
| NEUTRAL Wago | Shelly `N`; KP200 **Neutral**; socket **neutral** (wide slot); jumper to the NEUTRAL 2 Wago (18 AWG) |
| NEUTRAL 2 Wago (221-413) | jumper; DROK meter **N** (18 AWG); 5 V module `AC/N` (18 AWG) |
| Inlet ground | WAGO 221-415 **GROUND** |
| GROUND Wago | KP200 **Ground**; socket **ground** (round); heatsink ring terminal |
| Shelly `O` | SSR `T1`, **through the DROK CT clamp** |
| SSR `T2` | Socket **hot** (narrow slot) |
| CT leads | DROK meter CT terminals |
| Shelly `SW` | not connected (set input to detached) |

Shelly: one wire per terminal, strip 6–7 mm, 0.4 N·m max, 0.2–2.5 mm² (14 AWG is 2.08 mm²). Its manual says not to use its `L` terminals to power other devices, which is why the KP200 is fed from the Wago, not from a second Shelly `L` terminal. **If your box is already wired with the KP200 on a Shelly `L` terminal, move it to the Wago.**

**DROK meter:** the terminal names above are generic. Use the labels printed on the back of your meter for which two screws are the 50–300 V input and which two take the CT. The CT goes around the Shelly `O` → SSR `T1` wire alone; around hot and neutral together it reads zero. With it there, the meter shows the oven's draw (about 9.6 A / 1150 W while the SSR is on) and the line voltage whenever the rocker is on. If the watts read wrong or negative, turn the clamp around.

Identify hot / neutral / ground on the inlet with a meter (the fuse must be in the hot leg), not by lead colour.

### Low-voltage map

| NM-CYD-C5 | Pin | To |
| --- | --- | --- |
| P1 | 3 IO26 | SSR `T3` (+) |
| P1 | 4 GND | SSR `T4` (−) |
| P1 | 1 IO4 | MAX6675 SCK |
| P1 | 2 IO8 | not connected (same pin as CN1 pin 3) |
| CN1 | 1 3V3 | MAX6675 VCC |
| CN1 | 2 IO9 | MAX6675 SO |
| CN1 | 3 IO8 | MAX6675 CS |
| CN1 | 4 GND | MAX6675 GND |
| Back pad `S3` | 5 V | 5 V module `+V` (D8, red) |
| Back pad `S1` | GND | 5 V module `−V` (D9, black) |
| P5 | all | not connected (it faces the side wall; no plug fits) |

Pin numbers are from RockBase's schematic. CN1 is also the bus of the board's on-board AHT20 sensor; the MAX6675 shares it safely (the firmware never talks to the AHT20). Cable colours vary, so check each wire against its pin with a meter before landing it.

## 5. Probe in the oven

**No drilling.** The probe clamps to the oven's own wire rack and its lead leaves at the door. That keeps it away from the oven's wiring and puts it at the height of the board. The kit's probe has a threaded end of about M6 with a nut and a 50 cm braided lead (from kit listings, not measured).

1. **Unplug the oven and let it cool.** Take the rack out.
2. **Clamp the probe to the rack.** Stand the threaded end between two rack wires near the middle of the rack, beside where the board will sit: probe shoulder, washer, rack wires, washer, nut. Tighten until it can't turn. If the thread is too short for that, use an all-metal clip on the probe body instead. Nothing plastic, no tape, no tie.
   * The tip points at the board, 10 to 30 mm from its edge, and touches neither the board nor its tray.
   * Keep the tip, the clamp and every part of the lead at least 25 mm from the heating elements, above and below. The lead's braid is bare metal: it must never be able to sag onto an element.
3. **Route the lead** along a rack wire to the front, then out at the top corner of the door on the side away from the knobs. Close the door on it gently. The braid must not be cut or flattened; if the door won't close to within a few millimetres, choose another corner. A small gap costs some heating speed.
4. **Leave a loop of about 10 cm** outside, because the rack slides. Don't pull the rack out by more than the loop, and keep the lead off the oven's hot top. The controller box stands on the side the lead comes out, within 40 cm.
5. **Check before plugging in:** meter from the probe's metal body and from both lugs to the two flat blades of the oven's plug. All must read open. The oven has a grounded three-pin plug (per its manual), so the round pin may read connected; that is fine.
6. **Compare it with the board:** on the first empty runs, put a second thermocouple on a scrap PCB. The probe reads air near the board, and the board lags behind it.

**What would settle it for your oven:** one photo of the open oven from the front, showing the rack, the elements and the door edge. The published manual doesn't show the element spacing or the door gap.

If you ever want a permanent mount, a hole in the oven's wall works too, but only after looking behind the wall: no wiring or element end within 25 mm, metal washer and nut, lead clear of everything between the walls.

## 6. First power

1. Cord unplugged:
   * Continuity: inlet ground pin → socket ground, KP200 ground, heatsink.
   * No continuity between hot, neutral and ground with the rocker off.
   * No short between the board's `S3` (5 V) and `S1` (GND) pads, and none from either one to the inlet's pins.
   * No loose strands anywhere.
2. Set up the Shelly before any load is attached:
   * Settings: power-on default **off**, input detached, overpower 1400 W, `current_limit` 11 A, and a DHCP reservation in your router so its IP address stays the same.
   * Script: in the Shelly's web page, Scripts → Create script, paste [`firmware/shelly/reflow_supervisor.js`](../firmware/shelly/reflow_supervisor.js), Save, Start, and enable "Run on startup".
3. Oven **unplugged**, an incandescent lamp in the socket as a load, the bench sketch still on the board:
   * Rocker on, no USB cable plugged in → the controller boots from the 5 V module, the DROK meter lights and shows about 120 V, and the SSR LED stays off. If the screen stays dark, rocker off and check D8 / D9 polarity at the module.
   * Shelly on (from its web page or app) → lamp stays off.
   * `1` in the bench sketch → lamp on for 3 s, then off. The DROK meter shows the lamp's current while it is lit (a 60 W lamp is 0.5 A).
   * Shelly off → lamp can't light even with the SSR on.
4. Check socket polarity with a plug-in outlet tester (Shelly on, SSR on).

Leave the oven's own thermostat in circuit (set to maximum): it stays an independent hardware temperature limit outside the controller's firmware.

## 7. Reflow firmware

The firmware is in [`firmware/reflow_controller/`](../firmware/reflow_controller/). [Its README](../firmware/reflow_controller/README.md) has the Arduino IDE setup, every abort message and the tuning notes. It compiles for the ESP32-C5 and has been tested on a PC against a simulated oven and Shelly ([`firmware/host_test/`](../firmware/host_test/README.md)), not on hardware, so the first runs are bench work, in this order:

1. **Flash it** through the USB-C slot in the left side wall (USB-UART port). It's fine to flash with the rocker on: the board's input diode keeps the 5 V module from feeding back into your computer. Copy `secrets.example.h` to `secrets.h`, put in your Wi-Fi name, password and the Shelly's IP address, and upload. Calibrate touch when it asks.
2. **No mains, `SHELLY_REQUIRED false`:** press START. The SSR LED pulses and the serial monitor (115200) prints CSV lines. Pull the thermocouple plug: the run must abort with "Thermocouple not reading". (Left alone, the run aborts after a minute or two with "No temp rise: check probe", because nothing is heating the probe.) Set `SHELLY_REQUIRED true` again and re-flash.
3. **Lamp as the load, oven unplugged:** press START on the low-temp profile.
   * For about 5 s the screen says "arming" and the lamp stays off. That is the stuck-SSR check; the serial log then prints `# SSR off, Shelly reads 0.0 W` (a watt or two is fine) and `# running`.
   * The lamp pulses. The probe is not being heated, so after a minute or two the run aborts with "No temp rise: check probe". That is the correct result for this test.
   * Start again, and this time switch the Shelly off from its web page or app while the lamp is pulsing: within 15 s the run must abort with "Shelly opened its relay", and the lamp must stay off.
   * Start again, and with the lid on, tilt the front panel's bottom edge out far enough to reach the back of the board, and hold its **RST** button down while the lamp is pulsing (the 5 V module now keeps the board powered, so pulling the USB cable no longer simulates a dead controller): the lamp goes out at once (SSR released), and the Shelly opens its relay by itself within 30 s. Then let go of RST.
   * If the log ever prints `# Shelly status not understood`, note it: the relay and stuck-SSR checks are being skipped.
4. **Thermal run with the oven as the load** (empty oven, probe in the middle, bake profile, watch the whole time): log the Shelly's own temperature (`temperature.tC` in its status page) with the lid closed. The Shelly is rated to 40 °C ambient. The firmware limits a run to 15 minutes.
5. **First reflow run** on the low-temp profile, empty oven. Then tune from the CSV log.

## 8. Service

* Everything in the mains bay is reached by taking the lid off (8 screws, all visible). The meter and KP200 lift with it; with the slack from step 4.6 the lid lies on its back beside the box.
* DROK meter out: lid off, squeeze the clips on the two long sides, push it up and out.
* Display, its two cables and MAX6675: front panel (6 screws). With the lid on, swing the panel's bottom edge out and lower it out of the bead under the lid's front edge. Refit top edge first, with the heatsink frame's tabs in their slots. The MAX6675 comes off with one screw.
* Heatsink + SSR: lid and front panel off, two bar screws, frame out, lift.
* Shelly: lid off, two retainer screws, lift.
* Fuse: in the inlet's drawer, from outside, cord unplugged.
* 5 V module: lid off, two clamp screws, lift it off the cradle. Its four leads are soldered, so swap it by cutting and re-soldering them (or take its two AC leads out of the Wagos and unsolder the 5 V pair at the module).
* Firmware updates: plug a USB-C cable into the slot in the left side wall. Nothing else needs opening.
