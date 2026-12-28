# v14.0 audit (2026-12-27)

Status: **passed the CAD loop, not yet printed.** Nothing here has been built or tested with real parts.

One new bottom with the mounts printed into it, plus six small clamps. It is made for the lid and front panel that are already printed; v13.2 lid and v13.3 panel are assumed until the owner confirms.

## Compared with v13.7

| | v13.7 | v14.0 |
| --- | --- | --- |
| Separate mount parts | 14 | 6 |
| Mount screws | 14 (11 × M3×10, 2 × M3×16, 1 × M3×6) | 9 (6 × M3×10, 2 × M3×16, 1 × M3×6) |
| Parts held only by a snap lip | 4 Wagos | none |
| Intake slots partly covered | 2 of 11 | none |

## Part by part

"Held by" is with the lid off and the box upside down. Every screw threads into a 2.7 mm pilot or a 2.4 mm slot in the plastic; no inserts.

| Part | Dimension source | Held by | Screw | Already printed? | Service access | Result |
| --- | --- | --- | --- | --- | --- | --- |
| Display (NM-CYD-C5) | Maker's STEP model | Front panel standoffs | 4 × M3×6 pan | Panel: yes, version to confirm | Front panel off | PASS on a v13.3 panel |
| MAX6675 board | Photo (scaled) + listings | Pedestal on the pocket wall, shelf stops it turning | 1 × M3×6 pan | No | Front panel off, screw faces you | PASS, adjustable |
| Heatsink | Measured | Fence + bar over its front edge | 2 × M3×10 csk | No | Lid off, 2 screws, lifts out | PASS |
| SSR-40DA | Model size 62 × 45 × 23.5, not confirmed | Its own screws into the heatsink | Supplied screws | n/a | Lifts out with the heatsink | PASS; size and screws to be confirmed at assembly |
| Shelly 1PM Gen4 | Maker's page | Stops + clamp shared with the 5 V module | 1 × M3×10 csk | No | Lid off, 1 screw, lifts out | PASS |
| 5 V module (IRM-05-5) | Mean Well datasheet | Stops + the same clamp | the same screw | No | Lid off, 1 screw, lifts out (leads are soldered) | PASS |
| Wagos 3 × 221-415, 221-413 | Wago catalog | Own bay each, one bar over all four | 1 × M3×10 csk | No | Lid off, 1 screw, lift | PASS |
| DROK CT | Published drawings, two disagree | Seat, sliding jaw, bar through its window | 2 × M3×16, 1 × M3×10 csk | No | Lid off, 3 screws, open CT, lift | PASS, adjustable |
| KP200 | Measured, listing agrees | Lid bosses | 2 × #6-32 × 1/2" | Lid: yes | Lid off | PASS |
| DROK meter | Measured | Its own snap clips in the lid | none | Lid: yes | Lid off, squeeze the clips | PASS if it snaps firmly into the printed lid |
| Inlet, oven socket | Listing + coupons | Their own snap clips | none | No | Lid off | PASS if the coupons fitted; plug force lands on the clips |
| Probe lead at the box | Assumed 3 to 5 mm thick | Clamp inside the hole | 1 × M3×10 csk | No | Front panel off | PASS, adjustable |
| Probe in the oven | Listing: M6 thread | Clamped to the wire rack with nut and washers | Probe's M6 nut | n/a | Rack out | **OPEN**: element spacing and door gap not published |
| Mains and 5 V wires | n/a | Terminals, Wagos, solder; no wire leaves the box | n/a | n/a | Lid off | PASS |

## Dimensions and sources

| Part | Dimension (mm) | Value | Source | Confidence | Design allows |
| --- | --- | --- | --- | --- | --- |
| Shelly 1PM Gen4 | case | 37 × 42 × 16, ± 0.5 | [Shelly knowledge base](https://kb.shelly.cloud/knowledge-base/shelly-1pm-gen4) | High | 37.5 × 42.5 × 16.5, stands on end |
| Shelly 1PM Gen4 | solid corner beside the terminals | 3.1 | Same page, product picture scaled to 42 mm | Medium | 2.8 high stop under the terminals; clamp touches plain case only |
| MAX6675 board | width | 15 | Photo; [Newegg listing](https://www.newegg.com/p/295-00NA-000S7) | High | to 16 |
| MAX6675 board | length | 28 or 32 (listings disagree) | [Newegg](https://www.newegg.com/p/295-00NA-000S7), [iFuture](https://ifuturetech.org/product/max6675-module-with-k-type-thermocouple-sensor-module/); photo gives about 32 | Medium | ends are free |
| MAX6675 board | hole centre to terminal end | 17.5 | Photo only | **Low** | 12.5 to 20 |
| DROK / KWS-AC301 CT | depth along the wire | 31 or 40.6 | Meter drawings, two disagree | **Low** | 25 to 42 |
| DROK / KWS-AC301 CT | bottom to lowest point of the window | 20.8 | Scaled from a drawing | **Low** | 17.5 to 24 |
| DROK / KWS-AC301 CT | height, window | 46.5, 15 | Meter drawing | Medium | height to 49 |
| WAGO 221-415 | outside | 29.9–30 × 18.6–18.8 × 8.3–8.6 | [WAGO](https://www.wago.com/us/wire-splicing-connectors/compact-splicing-connector/p/221-415), [RS data sheet](https://docs.rs-online.com/ae0e/A700000008702369.pdf) | High | 30 × 19.2 × 9 bay |
| WAGO 221-413 | outside | 18.7 × 18.6 × 8.3 | [Data sheet](https://www.wesco.ie/sites/admin/plugins/elfinder/files/fegimewesco/PDFs/Wago/221413.pdf) | High | 18.7 × 19.2 × 9 bay |
| Mean Well IRM-05-5 | outside | 45.7 × 25.4 × 21.5 | [Mean Well](https://www.meanwell.com/Upload/PDF/IRM-05/IRM-05-SPEC.pdf) | High | ± 0.5 each way (no tolerance is published) |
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

* **Rounds 1 and 2: 3 problems, all fixed.** Wago bays too tight for the largest published Wago; one overhang under the MAX6675 pedestal slightly steeper than 45°; no room for size variation at the 5 V module's clamp.
* Between rounds: the wall beside the Shelly was shortened so it no longer stands in front of the Shelly's terminal screws.
* **Round 3: 0 problems.** Everything again on fresh renders.
* **Round 4: 0 problems.** The same checks on the exported 3MF files.

## Layouts considered

* Shelly with its wire entries up, as before: needs a separate retainer at each end, because only 3 mm of case is free beside the terminals. Standing it on end leaves plain case on top, so one clamp does it, and turns its terminals toward the Wagos.
* Wagos on their back edges under snap lips, as in v13.7: held by the lip only. On end, one screwed bar holds all four.
* A fixed CT mount without a jaw: two parts fewer, but the two published depths differ by 10 mm. Worth doing once the CT is measured.

## Most likely bench problems

1. A pilot hole too tight or too loose in your ASA: print the pilot-hole coupon first, before the bottom.
2. Stiff 14 AWG wires in the 15 mm channel in front of the Wagos: bend them upward before lowering the Wagos in.
3. The MAX6675 screw stripping its slot: snug only.
4. A probe lead thinner than 3 mm slipping in its clamp: add a turn of heat-shrink.
5. The fork lugs on the probe lead not passing the 8 mm hole: take them off, or bend them, and refit.

## Checked, and how

* CAD script (`tools/verify_enclosure.py`, [output](VERIFY-v14_0.txt)): fit, overlaps, retention in six directions, tilting out from under the one-sided clamps, largest and smallest published part, straight-down assembly, each part out with the others in place, 6 mm screwdriver access to all 9 mount screws, CT range ends, MAX6675 slot ends, open area of the 11 intake slots, straight probe paths to live parts.
* The exported v13.2 lid and v13.3 front panel files against the new bottom: no overlap; same screw positions, because both still come unchanged out of the same model.
* PrusaSlicer 2.7.2, 0.2 mm layers, no supports: the bottom and the six clamps slice without a warning.

## Not checked

* Bambu Studio, a real print, or any real part in its mount.
* Which versions of the lid and front panel are printed.
* Strength and heat: screw pull-out, plastic near the hot heatsink, heatsink temperature with the lid on.
* On the v13.2 lid PrusaSlicer reports "floating bridge anchors" and "long bridging extrusions". The lid is already printed and stays as it is; look at the two recesses beside the KP200 window for sagging.
* The oven's inside: element spacing and the gap at the door.
* The SSR's real size.
