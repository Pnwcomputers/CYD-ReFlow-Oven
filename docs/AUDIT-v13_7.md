# v13.7 audit (2026-12-27)

Status: **passed the CAD loop, not yet printed.** Nothing here has been built or tested with real parts.

## Part by part

"Mount" is what holds the part with the lid off. Every add-on screw threads into a 2.7 mm pilot in the plastic; no inserts, no holes in the printed bottom.

| Part | Dimension source | Held by | Screw | Already printed? | Service access | Result |
| --- | --- | --- | --- | --- | --- | --- |
| Display (NM-CYD-C5) | Maker's STEP model | Front panel standoffs | 4 × M3×6 pan | Panel: not confirmed | Front panel off | PASS |
| MAX6675 board | Photo (scaled) + listings | Own hole into a slot in the adapter | M3×6 pan | No | Front panel off, screw faces you | PASS, adjustable |
| MAX6675 adapter | Model of the printed stand | Drops over the 24 mm stand, locked in its tunnel | M3×10 csk | Stand: yes | Front panel off | PASS |
| Heatsink | Measured | Bar over its front edge, frame hooked into the front panel | 2 × M3×10 csk | No | Lid off, bar off, lifts out | PASS; frame is not locked while the front panel is off |
| SSR-40DA | Model size 62 × 45 × 23.5, not confirmed | Its own screws into the heatsink | Supplied screws | n/a | Lifts out with the heatsink | PASS; size and screws to be confirmed at assembly |
| Shelly 1PM Gen4 | Maker's page | Pocket + two sliding retainers on its solid corners | 2 × M3×10 csk | Pocket: yes | Lid off, 2 screws, lifts out | PASS, adjustable |
| 5 V module (IRM-05-5) | Mean Well datasheet | Printed cradle + clamp | 2 × M3×10 csk | Cradle: yes | Lid off, 2 screws, lifts out (leads are soldered) | PASS |
| Wagos 3 × 221-415, 221-413 | Wago catalog | A snap lip each, in a rack trapped under two lid bosses | Rack: M3×10 csk | No | Lid off, flex the lip | PASS; lip grip untested |
| DROK CT | Published drawings, two disagree | Bar through its window, sliding jaw | 2 × M3×16, 2 × M3×10 csk | No | Lid off, 2 bar screws, open CT, lift | PASS, adjustable |
| KP200 | Measured, listing agrees | Lid bosses | 2 × #6-32 × 1/2" | Lid: not confirmed | Lid off | PASS |
| DROK meter | Measured | Its own snap clips in the lid | none | Lid: not confirmed | Lid off, squeeze the clips | PASS if the coupon cell fits |
| Inlet, oven socket | Listing + coupons | Their own snap clips | none | Bottom: yes | Lid off | PASS if the coupons fitted; plug force lands on the clips |
| Probe lead at the box | Assumed 3 to 5 mm thick | Two-part clamp on the floor anchor | M3×10 csk | Anchor: yes | Front panel off | PASS, adjustable |
| Probe in the oven | Listing: M6 thread | Clamped to the wire rack with nut and washers | Probe's M6 nut | n/a | Rack out | **OPEN**: element spacing and door gap not published |
| Mains and 5 V wires | n/a | Terminals, Wagos, solder; no wire leaves the box | n/a | n/a | Lid off | PASS |

## Dimensions and sources

| Part | Dimension (mm) | Value | Source | Confidence | Design allows |
| --- | --- | --- | --- | --- | --- |
| Shelly 1PM Gen4 | case | 37 × 42 × 16, ± 0.5 | [Shelly knowledge base](https://kb.shelly.cloud/knowledge-base/shelly-1pm-gen4) | High | 37.5 tall |
| Shelly 1PM Gen4 | solid corner beside the terminals | 3.1 | Same page, product picture scaled to 42 mm | Medium | Finger 2.8 wide, slides ± 1 |
| MAX6675 board | width | 15 | Photo; [Newegg listing](https://www.newegg.com/p/295-00NA-000S7) | High | to 16 |
| MAX6675 board | length | 28 or 32 (listings disagree) | [Newegg](https://www.newegg.com/p/295-00NA-000S7), [iFuture](https://ifuturetech.org/product/max6675-module-with-k-type-thermocouple-sensor-module/); photo gives about 32 | Medium | ends are free |
| MAX6675 board | hole centre to terminal end | 17.5 | Photo only | **Low** | 12.5 to 20 |
| DROK / KWS-AC301 CT | depth along the wire | 31 or 40.6 | Meter drawings, two disagree | **Low** | 25 to 42 |
| DROK / KWS-AC301 CT | bottom to lowest point of the window | 20.8 | Scaled from a drawing | **Low** | 17.5 to 24 |
| DROK / KWS-AC301 CT | height, window | 46.5, 15 | Meter drawing | Medium | height to 49 |
| WAGO 221-415 | outside | 29.9–30 × 18.6–18.8 × 8.3–8.6 | [WAGO](https://www.wago.com/us/wire-splicing-connectors/compact-splicing-connector/p/221-415), [RS data sheet](https://docs.rs-online.com/ae0e/A700000008702369.pdf) | High | 30.6 × 19 × 8.8 bay |
| WAGO 221-413 | outside | 18.7 × 18.6 × 8.3 | [Data sheet](https://www.wesco.ie/sites/admin/plugins/elfinder/files/fegimewesco/PDFs/Wago/221413.pdf) | High | 19.4 × 19 × 8.8 bay |
| Mean Well IRM-05-5 | outside | 45.7 × 25.4 × 21.5 | [Mean Well](https://www.meanwell.com/Upload/PDF/IRM-05/IRM-05-SPEC.pdf) | High | clamp gaps 0.2 to 0.3 |
| KP200 | overall | 128.65 × 84.65 × 43.9 | [Data sheet copy](https://www.scribd.com/document/1011200746/KP200-US-1-0-Datasheet) | High | model 129 × 85 × 44 |
| DROK meter | body | 73.37 × 45 × 21.47 | Owner measured | High | cutout 74.0 × 45.6, coupon |
| Heatsink | outside | 80 × 49.4 × 51 | Owner measured | High | 0.6 fence clearance |
| NM-CYD-C5 | PCB, holes | 86 × 50, 78 × 42 | [RockBase STEP](https://github.com/RockBase-lab/NM-CYD-C5) | High | coupon |
| Probe | thread | about M6 | Kit listings (iFuture above) | Medium | nut and washers |
| TO1313SBD oven | plug, rack | grounded 3-pin, sliding wire rack | [Manual](https://manuals.plus/blackanddecker/blackanddecker-t01313sbd-to1313swd-manual) | Medium | n/a |

## Caliper checks, most important first

None of these blocks printing: the mounts cover the ranges shown. Check before final assembly.

1. CT depth, from one flat face to the other along the wire: 25 to 42.
2. CT bottom face to the lowest point of its hole: 17.5 to 24.
3. MAX6675 hole centre to the edge at the green terminals: 12.5 to 20.

## Design loop

* **Round 1: 6 problems, all fixed.** Shelly retainers printed with an unsupported plate; CT base roof over the key was open on one side; MAX6675 adapter had a small part starting in mid-air; a 42 mm deep CT hit the base; the MAX6675 screw bit too little in the middle of its slot; the CT key's way in was blocked after the mount got longer.
* **Round 2: 0 problems.** Everything again, plus lifting each part straight out. The third 221-415 has to move sideways after about 20 mm because a lid boss is above it.
* **Round 3: 0 problems.** Same checks on fresh renders and the exported print files.

## Most likely bench problems

1. A pilot hole too tight or too loose in your ASA: print the pilot-hole coupon first.
2. A Wago lip too stiff or too weak: try one Wago in the rack before wiring.
3. The three small-footed parts coming off the plate: use a 4 mm brim.
4. A probe lead thinner than 3 mm slipping in its clamp: add a turn of heat-shrink.
5. The fork lugs on the probe lead not passing the 8 mm hole: take them off, or bend them, and refit.

## Checked, and how

* CAD script (`tools/verify_enclosure.py`, [output](VERIFY-v13_7.txt)): fit, overlaps, retention in six directions, way in for each add-on, 6 mm screwdriver access to all 13 add-on screws, CT range ends, MAX6675 slot ends, open area of the 11 intake slots, straight probe paths to live parts.
* The add-ons against the exported v13.4 bottom file: no overlap.
* PrusaSlicer 2.7.2, 0.2 mm layers, no supports: the kit slices with only a "low bed adhesion" note on the side bracket, CT jaw and probe clamp base.

## Not checked

* Bambu Studio, a real print, or any real part in its mount.
* Strength and heat: screw pull-out, lip fatigue, heatsink temperature with the lid on.
* On the unchanged v13.2 lid PrusaSlicer reports "floating bridge anchors" and "long bridging extrusions". The cause was not traced; the KP200 recess roofs are the likely place.
* The oven's inside: element spacing and the gap at the door.
* The SSR's real size, and whether the v13.4 bottom on hand printed true to size.
