// ============================================================================
//  DIY Reflow Oven Controller — Compact Bench Enclosure (v13.7, X1C)
//  Parametric OpenSCAD model for Bambu X1C. PRINT IN ASA. No supports.
//
//  v13.0 (2026-11, compact layout): 250 x 155 x 83 -> 184 x 140 x 83 mm.
//  v13.1 (2026-12, pre-print review): a fourth cable-tie anchor in the display
//  pocket, in line with the thermocouple hole, as the lead's strain relief.
//  Bottom shell only; lid, front panel and coupons unchanged.
//  v13.2 (2026-12, pre-print audit):
//  - MAX6675: the low two-pad saddle is replaced by a raised stand. Modules
//    sold "pre-soldered" have their header pins pointing DOWN (breadboard
//    style); on the old saddle the header landed on a pad 4 mm above the
//    floor and the DuPont plugs had nowhere to go. The board now sits 24 mm
//    up on one pad under its middle, so plugs fit below (pins down) or above
//    (pins up), and the header end hangs free for any board 25-32.5 long.
//  - NO HEAT-SET INSERTS anywhere. Every screw threads straight into the
//    plastic: M3 pilot holes 2.7 mm (lid screws 10 deep, front-panel screws
//    8 deep, display standoffs 5.5 deep, running into the panel), KP200
//    pilot 2.8 mm through lid and boss (10 mm of thread, #6-32 or M3).
//    Screws lengthened to suit: lid and front panel M3 x 10 countersunk,
//    display M3 x 6 pan head, KP200 #6-32 x 1/2" (or M3 x 12).
//  - pilot_hole_coupon: five bosses, 2.5-2.9 mm pilots, to check the hole
//    size on your printer before the big parts.
//  v13.3 (2026-12, first print): the display board that arrived in the
//  "NerdMiner 2.8" pack is a RockBase NM-CYD-C5 (ESP32-C5, CYD footprint),
//  not the Elecrow CrowPanel the mount was drawn from. Its holes are
//  78 x 42 apart (the panel had 78.7 x 47), so the screws missed. Board
//  geometry now from RockBase's STEP (github.com/RockBase-lab/NM-CYD-C5,
//  3D_NM-CYD-C5-3D.step) and their own case (window, standoff size):
//  - standoffs on the 78 x 42 pattern; PCB 86 x 50
//  - the board's 1.25 mm connectors (CN1, P1) are on the edge that now
//    faces UP, so the cable zone moved from below the board to above it
//  - USB-C slot moved to the board's USB-UART port (the lower of its two
//    ports as seen from the back), in the same side wall
//  - standoffs keep 8.5 mm outside but are trimmed flat on the screen side
//    so they clear the LCD module
//  - window from RockBase's case: 62 x 44.2
//  Front panel, bottom shell (USB slot) and display coupon change; the lid
//  does not. The variable names keep the crow_ prefix.
//  v13.4 (2026-12): the display is powered INSIDE the box. A Mean Well
//  IRM-05-5 (sealed 5 V / 1 A module, 45.7 x 25.4 x 21.5) stands on its long
//  side on the mains floor under the KP200, pins facing the inlet, in a
//  cradle: two 3 mm rails (a cable tie passes under it between them) and an
//  end stop at each end; the pocket wall is its back stop. Its AC pins tap the
//  HOT / NEUTRAL junctions; its 5 V pair goes through the SSR control slot to
//  the board's 5 V / GND test pads (S3 / S1: the USB-C ports and P5 all face
//  the side wall, so no plug can be fitted from inside). Bottom shell only.
//  v13.5 (2026-12): no component is held by a cable tie, by the lid or by
//  nothing any more, except the meter's CT, which is still open (unmeasured).
//  Eight add-on parts, all of which also fit an already printed v13.2-v13.4
//  bottom (the 5 V ones need v13.4's cradle):
//  - max_adapter: drops over the MAX6675 stand, locked by one M3x10; the
//    module stands upright on it, held by an M3x6 through its own hole
//  - heatsink_frame + heatsink_bar: hold the heatsink down in its fence
//  - side_bracket, shelly_tabs, psu_post, psu_clamp: hold the Shelly and the
//    5 V module from above
//  - wago_rack: one lipped bay per Wago
//  Lid, front panel and coupons unchanged.
//  v13.6 (2026-12): the meter's CT has a mount, so nothing is loose any more.
//  - ct_base, ct_jaw, ct_bar: the CT stands between a fixed post and a
//    sliding jaw; a bar through its own window, beside the wire, clamps it
//    down. Takes bodies 26-40 deep; sized for the CT sold with this meter
//    (KWS-AC301 drawings: body 30 wide, 46.5 tall, window 15).
//  - It only fits where the Wago rack stood, so the rack is redrawn for the
//    corner between the inlet and the Shelly: wire entries up, reached
//    from above with the lid off.
//  v13.7 (2026-12): no holes in the floor at all, so a v13.4 bottom is used as
//  printed and the bottom's model is v13.4's again.
//  - ct_base slides two tongues into the tunnels of the floor's wire anchors;
//    ct_key, held by one screw from above, stops it sliding back out.
//  - wago_rack's two uprights stand under two of the lid-screw bosses.
//  - side_bracket is screwed to the rack and trapped between the pocket wall,
//    the Shelly's pocket and the 5 V module's end stop.
//  - psu_post has a tongue in the third anchor; the 5 V clamp ties it to the bracket.
//
//  v13.0 changes.  Same parts, same wire list. What changed, and why:
//  - The low-voltage bay was a full-depth 89 mm column holding a display that
//    is 12 mm deep: about a litre of air. It is now a POCKET behind the front
//    panel (17 mm deep at the top, 31 mm at the floor), closed off from the
//    mains bay by a stepped wall. The KP200 sits in the lid above the pocket:
//    its faceplate overhangs its body by 29 mm, and the pocket uses that.
//  - The mains bay keeps its floor area. Heatsink + SSR stay at the front with
//    the same intake slots and lid vents; the junction zone (Wagos, CT) is at
//    the rear between the oven socket and the inlet.
//  - Inlet: rear wall, 12 mm lower. Its wiring runs under the KP200 body.
//  - DROK meter: crosswise in the lid, so it reads from the front.
//  - Lid screws: 8 (was 9), in bosses hung from the walls and in the two front
//    posts. No boss stands on the floor, and none hides under the KP200
//    faceplate.
//  - Lid, inside: an L-shaped rib keeps the heatsink in its fence and screens
//    the meter and the KP200 from the lid slots; two ribs stiffen the lid at
//    the KP200; a bead along the front edge sits in a chamfer on the front
//    panel and holds the panel's top edge.
//  - Floor: a cable-tie saddle takes any common MAX6675 module (the old 4-boss
//    pattern was a guess), and three cable-tie anchors for the wiring.
//  - Front panel: two full-height posts in the intake gap either side of the
//    intake slots, two low posts in the pocket. 6 screws as before. To take
//    the panel off with the lid on: remove the screws, swing the bottom edge
//    out, lower the panel out of the bead.
//  - Unchanged: the display mount (standoffs, window, connectors-down, USB-C
//    through the side wall), the KP200 mount, every snap-in cutout, the SSR
//    orientation (AC terminals toward the oven-socket wall). All v12 coupons
//    stay valid.
//
//  NOTE: enclosure geometry only, not wiring approval. Verify current
//  ratings, fuse value, wire gauge, strain relief, grounding, creepage and
//  the physical part dimensions before using with mains voltage.
//
//  Coordinate system (installed):
//    X = width  (oven-socket wall x=0 -> USB-C / thermocouple wall x=box_w)
//    Y = depth  (rear wall y=0, inlet side -> FRONT panel y=box_d)
//    Z = height (floor -> lid)
//  Seen from the front, +X is on the viewer's LEFT: the display is on the
//  left of the front panel, the heatsink intake slots on the right.
//  To keep left/right out of it, the comments below call the two side walls
//  the SOCKET WALL (x = 0, on your right as you face the front) and the
//  USB WALL (x = box_w, on your left).
// ============================================================================

/* [Render selector] */
part = "assembly"; // ["bottom","lid","front_panel","assembly","assembly_open","keepouts","display_test_coupon","iec_test_coupon","kp200_test_coupon","oven_socket_coupon","iec_trim_plate","drok_meter_coupon","pilot_hole_coupon","max_adapter","heatsink_frame","heatsink_bar","side_bracket","shelly_tabs","psu_post","psu_clamp","wago_rack","ct_base","ct_jaw","ct_bar","ct_key","lead_clamp_base","lead_clamp_top","retainers"]

/* [Wall thicknesses] */
wall_t = 3;
floor_t = 3;
lid_t = 3;
fp_t = 3;                   // front panel thickness

/* [Display board: RockBase NM-CYD-C5 (CYD footprint) — board frame] -- v13.3
   STEP (3D_NM-CYD-C5-3D.step): PCB X 0..86, Y 10..60, display on -Z, parts
   on +Z. Board frame here: origin = PCB centre, x' = 43 - X (+x' toward the
   USB-C edge), y' = Y - 35 (+y' toward the speaker-jack edge), display on
   +z'. Installed: x' -> box +X, y' -> box -Z, so the CN1/P1/microSD edge
   is at the TOP and the speaker jack at the bottom. */
crow_pcb_w = 86;            // STEP: 85.98
crow_pcb_h = 50;            // STEP: 49.97
crow_pcb_t = 1.6;           // STEP
crow_hole_w = 78;           // STEP: holes at X 4 / 82, d 3.4
crow_hole_h = 42;           //       and Y 14 / 56
crow_lcm_x0 = -35.5;        // LCD module: not in the STEP. RockBase's case
crow_lcm_x1 = 35.5;         //   posts leave X 7.2..78.8 for it; keep that clear
crow_lcm_h = 50;
crow_lcm_t = 3.5;           // 2.8" TFT module; RockBase's case allows ~3.3
crow_back_depth = 5.55;     // STEP: tallest back-side part 4.65 (speaker jack); 0.9 margin
crow_glass_gap = 0.6;       // air gap glass -> panel; keeps the bezel off the resistive touch
crow_standoff_h = crow_lcm_t + crow_glass_gap;
crow_boss_dia = 8.5;
crow_boss_inner = 35.8;     // |x'| where the standoffs are trimmed flat (screen side)
crow_pilot_dia = 2.7;       // M3 screw threads into the plastic (no insert)
crow_pilot_depth = 5.5;     // from the standoff top: 4.1 standoff + 1.4 into the 3 mm panel; M3x6 through the 1.6 PCB engages 4.4
// Window: RockBase's case opening (X 13.71..75.71, centred on Y 35) is
// 62 x 42.6. Kept 62 wide; 44.2 tall as before (the 2.8" active area is 43.2).
crow_win_x0 = -32.71;
crow_win_x1 = 29.29;
crow_win_h = 44.2;
crow_win_chamfer = 1.5;     // 45 deg, outer face; printable face-down
// 1.25 mm 4-pin connectors on the top edge (STEP, board x'): P1 (IO4, IO8,
// IO26, GND) -32.76..-22.71, CN1 (3V3, IO9, IO8, GND) -18.03..-7.98.
// microSD slot between them and the USB edge: x' -4.2..11.9, card enters from the top edge.
crow_conn_x0 = -32.76;
crow_conn_x1 = -7.98;
crow_cable_zone = 13;       // ABOVE the board: plug (~5) + cable bend; ends at the shell top
crow_bot_zone = 14;         // below the board: speaker jack (unused) and the pocket's low posts
crow_spk_x0 = 10.55; crow_spk_x1 = 18.16;   // speaker jack (PH2.0, bottom edge)
// USB-C (STEP): USB-UART port Y 18.56..27.50 -> y' -11.97; axis 1.18 mm behind the PCB back face.
// (The native-USB port, y' -1.41, is not reachable from outside.)
crow_usb_y = -11.97;
crow_usb_axis_behind_back = 1.18;
usb_slot_along_y = 9;       // opening through the USB wall; fits overmolds up to ~13.5 x 7.5
usb_slot_along_z = 15;
usb_plug_t = 6.5;           // keepout for a typical USB-C overmold (APPROX)
usb_plug_w = 12.4;
crow_edge_gap = 0.5;        // standoff boss to USB wall

/* [Box outer dimensions] */
box_w = 184;                // v13: was 250. 36 mm spare per side on the 256 mm bed
box_d = 140;                // v13: was 155. KP200 faceplate (129) + 2 behind + 9 in front
box_h = 83;                 // v13.3: fixed (was derived from the CrowPanel's 54 mm board; unchanged)

/* [Low-voltage pocket behind the front panel] -- v13
   Interior: lv_w wide, against the USB wall. Its rear wall is stepped: at
   the floor the pocket is lv_low_d deep (room for the MAX6675 and the cable
   bends); above lv_step_z0 the wall leans forward at 45 degrees to lv_top_d,
   which keeps it in front of the KP200's front mounting screw. */
lv_w = 89;                  // the board needs 88.7 (PCB 85.7 + bosses)
lv_wall_t = 2;
lv_top_d = 17;              // display stack is 11.25 deep
lv_low_d = 31;
lv_step_z0 = 58;            // mains-side face is vertical up to here
lv_slope_drop = 1.4;        // pocket-side face runs this much lower: the 45-degree part is 2.4 mm thick

/* [DROK AC meter (B0B3WVG2V9), lid mount] -- v13: crosswise, reads from the front
   Measured by Jon 2026-11-21: face 76.5 x 48, body 73.37 x 45, body depth
   21.47 below the face. Snap-in from above. Long axis along X. */
drok_face_l = 76.5;
drok_face_w = 48;
drok_body_l = 73.37;
drok_body_w = 45;
drok_body_d = 21.47;
drok_cut_l = 74.0;          // cutout = body + ~0.6; confirm with drok_meter_coupon
drok_cut_w = 45.6;
drok_panel_t = 3;           // lid thickness at the meter; < lid_t pockets the underside for the clips
drok_wire_zone = 7;         // screw heads + wires leaving sideways below the body
drok_center_x = 46;
drok_center_y = 38;         // behind it: the rear lid screw at the socket wall; in front: the heatsink hold-down and the vents

/* [Mains side: SSR + heatsink]
   MEASURED heatsink 80 x 49.4 x 51; SSR APPROX 62 x 45 x 23.5 on the
   heatsink's REAR (-Y) face, terminals facing the rear. AC terminals (1, 2)
   at the SSR's end toward the socket wall, DC terminals (3, 4) at its end
   toward the display pocket. */
hs_len_x  = 80;
hs_dep_y  = 49.4;
hs_h      = 51;
hs_x0     = 7;
intake_gap = 10;            // v13: was 8. Plenum in front of the fins, and room for the two front posts
hs_y0     = box_d - fp_t - intake_gap - hs_dep_y;   // = 77.6
hs_clear  = 0.6;
ssr_len_x = 62;
ssr_h_z   = 45;
ssr_dep_y = 23.5;
ssr_x0    = hs_x0 + (hs_len_x - ssr_len_x) / 2;
ssr_z0    = floor_t + (hs_h - ssr_h_z) / 2;
ssr_y0    = hs_y0 - ssr_dep_y;
heatsink_top_z = floor_t + hs_h;
ssr_wire_band = [ssr_y0 - 12, ssr_y0 + 8];          // y band the straight wires leave the clamps in
ssr_wire_zone = 14;         // kept free behind the terminal face (screw heads, clamps, cover); the wires leave sideways
hs_hold_gap = 0.5;          // lid rib stops this far above the heatsink
hs_hold_t = 2.4;
hs_hold_y = 4;              // rib centre, measured from the heatsink's rear (SSR) face
lid_rib_h = 8;              // two stiffening ribs under the lid, behind and in front of the KP200
lid_rib_t = 2.4;

/* [Mains side: FILSHU fused IEC C14 inlet, rear wall] */
inlet_face_w = 50;
inlet_face_h = 30;
inlet_body_depth = 28;
inlet_wire_clearance_depth = 20;
inlet_cutout_w = 48.0;
inlet_cutout_h = 27.5;
inlet_clip_panel_t = 1.5;
inlet_clip_relief_w = 3;
inlet_clip_relief_extra_h = 2;
inlet_center_x = 120;
inlet_center_z = 19;        // v13: was 31. Lowest position the clip reliefs allow; the KP200 body is above its wiring
inlet_screw_pattern = "none";
inlet_screw_spacing = 40;
inlet_screw_dia = 3.4;

/* [Mains side: KP200 lid mount]  (mount unchanged from v10.3) */
kp_wid_x = 85;
kp_len_y = 129;
kp_depth_z = 44;
kp_screw_spacing = 83;
kp_center_x = 129.5;        // faceplate x 87..172: a 12 mm strip stays free along the USB wall for lid screws
kp_center_y = box_d - fp_t - 6 - kp_len_y / 2;
kp_window_x = 46;
kp_window_y = 72;
kp_ear_w = 22;
kp_ear_h = 20;
kp_ear_recess = 1.2;
kp_ear_corner_r = 3;
kp_ear_chamfer = 1.2;
kp_hole_skin = 0.2;         // one-layer skin over the KP200 holes at the recess roof (0 = open holes); pierce at assembly
kp_capscrew_offset = 6;
kp_capscrew_protrude = 6;
kp_capscrew_clear_dia = 5;
kp_lid_boss_h = 7;
kp_lid_boss_dia = 9;
kp_pilot_dia = 2.8;         // v13.2: no insert. Pilot through the lid and the 7 mm boss: #6-32 (or M3) threads 10 mm of plastic
kp_body_x = 45; kp_body_y = 70.5; kp_body_z = 45;   // MEASURED

/* [Mains side: NEMA 5-15R oven socket, socket wall] */
os_face      = 27;
os_depth     = 35;
os_cut       = 24.75;
os_panel_t   = 2.5;
os_pocket_margin = 3;
os_center_y  = 21;
os_center_z  = 22;

/* [Mains side: Shelly 1PM Gen4 pocket, USB wall] */
shelly_h = 37; shelly_w = 42; shelly_t = 16;
shelly_clear = 0.6;
shelly_y0 = 58;
shelly_rib_t = 2;
shelly_rib_h = 20;
shelly_lip_h = 8;

/* [Mains side: junction zone (3 x WAGO 221-415 and the meter's CT), floor]
   WAGO 221-415 is 30 x 18.6 x 8.4 mm. v13.5: each sits in its own bay of the
   add-on wago_rack. v13.6: the rack stands in the corner between the inlet and
   the Shelly, and the CT has this zone to itself. */
jz_x0 = 36;                 // past the oven socket body
jz_y1 = ssr_y0 - ssr_wire_zone;   // = 40.1; the SSR's terminal zone starts here
jz_h  = 37;
tie_h = 5;                  // cable-tie anchors: a 5 x 3 mm tunnel under a 2 mm bar

/* [Mains side: 5 V supply for the display, floor under the KP200] -- v13.4
   Mean Well IRM-05-5, 45.7 (L) x 25.4 (W) x 21.5 (H) mm, pins on an L x W
   face. Stands on an L x H side: footprint L (X) x H (Y), W tall, pin face
   toward the rear wall (-Y), back face 2.5 mm off the pocket wall so a tie
   fits round it. AC end toward the Shelly (+X), DC end toward the control
   slot (-X): the 5 V pair stays short and away from the AC leads. */
psu_l = 45.7; psu_w = 25.4; psu_h = 21.5;
psu_clear = 0.3;
psu_x0 = 108;               // clears the tie anchor at (100, 84) with its end stop
psu_back_gap = 2.5;         // pocket wall to the module's back face: the tie runs here
psu_rail_h = 3;             // the tie passes under the module between the rails
psu_rail_w = 6;
psu_stop_t = 2;
psu_stop_h = 12;            // end stops, from the floor
psu_pin_zone = 18;          // pins + soldered, sleeved leads in front of the pin face

/* [Mains-side retainers] -- v13.5
   Add-on parts. v13.7: none needs a hole in the printed bottom. They lock into
   its wire anchors, its lid-screw bosses and the walls of its pockets; the
   heatsink frame's tabs sit in two of the front panel's intake slots. */
add_pilot = 2.7;
tg_w = 4.6; tg_h = 2.5;     // tongue for an anchor's 5 x 3 tunnel
pc_sx = 101.7;              // 5 V clamp's screw into the post
// heatsink frame + bar
hf_slot_i = [1, 9];         // intake slots the two uprights stand behind
hf_w = 8; hf_y0 = 127.8; hf_top_gap = 0.5; hf_bar_t = 3.6; hf_bar_reach = 8;
// Shelly / 5 V bracket, 5 V clamp
sb_x0 = 156.3; sb_x1 = 161.5; sb_xa = 153.9;
pc_t = 2.8; pc_z0_gap = 0.2; pc_x0 = 98; pc_y0 = 69; pc_y1 = 79; pc_tw = 14; pc_tt = 2;
// Wago rack (v13.6): 221-415 = 30 x 18.6 x 8.4, 221-413 = 18.8 wide. Each stands
// on its back edge, wire entries up.
wr_x0 = 146; wr_y0 = 3.4; wr_z0 = 11; wr_wall = 1.6; wr_shelf = 1.4;
wr_bay_t = 8.8; wr_lip = 0.8; wr_d = 18.6 + 0.4;
wr_w5 = 30.6; wr_w3 = 19.4;
// CT mount (v13.6). GL-KH16AL split-core CT sold with the KWS-AC301 / DROK meter.
// From the meter's published drawings: body 30 wide, 46.5 tall, window 15, 36.5
// over the hinge and latch. Depth along the wire: 31 assumed (one drawing says
// 40.6, the photos scale to 26-31, the similar PZCT-02 is 29-31), hence the jaw.
ct_w = 30; ct_h = 46.5; ct_dep = 31; ct_dep_min = 25; ct_dep_max = 42;
ct_win = 15.2; ct_win_z = 20.8;     // window, and its lowest point above the CT's base (scaled from the drawing)
ct_yc = 21;                 // hinge side toward the rear wall or the SSR, either way round
ct_x0 = 44.5;               // fixed post's face
ct_z0 = 8.3;                // top of the base plate: just above the two old tie anchors
ct_post_top = 25.5;         // with M3 x 16 the bar clamps windows that start 17.4 to 24 above the base
ct_bar_w = 10; ct_bar_h = 5; ct_bar_r = 7;
ct_bar_z = ct_z0 + ct_win_z;
ct_jaw_l = 8.5; ct_jaw_s = 4.2;     // jaw length; its face to its screws
ct_slot_y = 30.5;

/* [Low-voltage pocket: MAX6675 stand] -- v13.2
   Common modules are 25..32.5 mm long and 15..16 mm wide, with one hole or
   none, a 5-pin header at one end and the thermocouple screw block at the
   other. Pre-soldered modules usually have the header pins pointing DOWN.
   The board sits on ONE pad under its middle, raised max_stand_h above the
   floor, its terminal end at max_end_x (toward the USB wall), held by a cable
   tie through a tunnel in the pad. The header end overhangs the pad, so the
   DuPont plugs fit under the board (pins down) or on top (pins up). */
max_len = 32.5;             // longest common module
max_len_min = 25;           // shortest common module
max_wid = 16;
max_pad_w = 16.4;           // clear width between the lips
max_pad_len = 10;
max_stand_h = 24;           // board underside above the floor: header pin (8.5) + DuPont housing + wire bend
max_lip_t = 1.2;
max_lip_h = 2;
max_hdr_band = 4;           // header row + its solder joints, from the board's header end
max_tblock_band = 8;        // screw block + its solder tails, from the terminal end
max_end_x = 166;            // the board's terminal end
max_pad_x0 = max_end_x - max_tblock_band - max_pad_len;   // = 148
max_tie_w = 5;              // tie tunnel through the pad (along Y), 5 x 3 mm under a 2 mm roof
max_tie_h = 3;
max_dupont = 22;            // plugs + wire bend, above (pins up) or below (pins down) the board

/* [MAX6675 screw adapter] -- v13.5
   Add-on for the v13.2-v13.4 stand: a saddle drops over the column, one M3
   screw through its front strap runs into the column's old tie tunnel and
   locks it. It carries the board UPRIGHT, parts facing the front panel, so the
   mounting screw and both terminal screws are driven straight from the front.
   Board (GODIYMODULES "V328", from the product photo, rectified and scaled by
   its 2.54 mm header): 15 wide, about 32 long, one 3.2 hole on the centreline
   17.5 from the terminal end. The screw sets the position, so the length does
   not have to be exact; the lips take a 15-16 wide board. */
ma_brd_l = 32; ma_brd_w = 15; ma_brd_t = 1.6;
ma_brd_h = 13;              // board + terminal block
ma_hole_from_end = 17.5;    // hole to the terminal end
ma_end_x = 160;             // terminal end: 21 mm to the USB wall for the fork lugs
ma_lip_gap = 16.2;          // between the lips above and below the board
ma_lip_h = 1.4;             // lips stay below the board's front face
ma_back_y = 106.3;          // 0.3 off the pocket's rear wall
ma_plate_t = 3;
ma_ped_h = 2;               // pedestal: solder tails hang free around it (and into the windows)
ma_skirt_t = 3;
ma_gap = 0.25;              // saddle to column, each side
ma_skirt_z0 = 19;
ma_strap_t = 3.2;           // front strap; the display's tallest part in front of it is 4 mm off
ma_strap_z0 = 22.7;         // just above the display's speaker jack (z 17.9-22.2)
ma_lock_z = 23.45;          // lock screw axis, in the 3 mm tunnel (z 22-25)
ma_slot_w = 2.4; ma_adj = [5, 2.5];

/* [Low-voltage pocket: thermocouple hole, USB wall] */
tc_gland_dia = 8;
tc_gland_y = 116;
tc_gland_z = 14;

/* [SSR control pass-through: slot through the pocket's rear wall]
   Closed slot (the wall above it leans over the pocket). Thread the cable's
   bare end through from the pocket side. */
ctrl_slot_w = 6;
ctrl_slot_x = 97;
ctrl_slot_z0 = 12;
ctrl_slot_z1 = 30;

/* [Lid outlet slots over the heatsink fin field]
   The rearmost slot edge must stay forward of (SSR terminal face y) +
   (shell_h - SSR top), so a 45-degree probe cannot reach the terminals. */
vent_slot_w = 3;
vent_slot_len = 66;
vent_slot_count = 6;
vent_slot_gap = 6;
vent_center_x = hs_x0 + hs_len_x / 2;
vent_center_y = hs_y0 + hs_dep_y / 2 + 3;

/* [Front-panel intake slots in front of the heatsink] */
intake_slot_w = 3;
intake_slot_count = 11;
intake_slot_gap = 6;
intake_z0 = floor_t + 3;
intake_z1 = 30;

/* [Heatsink locator fence] */
fence_t = 2;
fence_h = 5;
fence_stub = 8;

/* [Front panel fixing]
   Panel screws: M3 countersunk from the front, threading into pilot holes in the posts.
   Mains side: two full-height posts standing in the intake gap, one on
   each side of the intake slots (they also carry lid screws). Pocket: two low
   posts under the board's cable zone. The lid holds the panel's top edge. */
post_d = 10;                 // low pocket posts, depth (Y)
fp_pilot_dia = 2.7;
fp_pilot_depth = 8;            // M3x10 countersunk through the 3 mm panel engages 7 mm, 1 mm short of the bottom
fp_screw_clear = 3.4;
fp_screw_csk = 6.4;
fp_screw_csk_depth = 1.7;
fp_post_dc_h = 12;
fp_top_chamfer = 1.5;        // 45-degree chamfer on the panel's top outer edge; a bead under the lid's front edge sits in it
fp_bead_gap = 0.3;

/* [Lid screws: M3 straight into pilot holes, no inserts] */
boss_outer_dia = 8;
boss_pilot_dia = 2.7;
boss_pilot_depth = 10;      // M3x10 countersunk through the 3 mm lid engages ~6.8 mm
lid_screw_clear_dia = 3.4;
lid_screw_csk_dia = 6.4;
lid_screw_csk_depth = 2.0;
corbel_h = 18;               // length of a wall-hung boss below the lid seat
corbel_off = boss_outer_dia / 2 + 0.5;   // boss centre to the wall's inner face

/* [Rubber feet] */
foot_inset = 12;
foot_dia = 12;
foot_recess_depth = 0.8;

/* [Preview helpers] */
show_components = true;
component_alpha = 0.20;

/* [Print/render] */
$fn = 48;
eps = 0.02;

// ============================================================================
//  Derived values
// ============================================================================
shell_h  = box_h - lid_t;
inner_h  = shell_h - floor_t;
fp_in    = box_d - fp_t;             // panel inner face (shell walls/floor end here)

dc_x_max = box_w - wall_t;
lv_x0    = dc_x_max - lv_w;          // pocket interior starts here (= 92)
dc_x_min = lv_x0;
dc_w     = lv_w;
lv_y_top = fp_in - lv_top_d;         // pocket-side face of the upper wall (= 120)
lv_y_low = fp_in - lv_low_d;         // pocket-side face of the lower wall (= 106)
lv_ac_y_top = lv_y_top - lv_wall_t;  // mains-side faces (= 118, 104)
lv_ac_y_low = lv_y_low - lv_wall_t;
lv_step_z1  = lv_step_z0 + (lv_ac_y_top - lv_ac_y_low);      // top of the 45-degree part, mains side (= 72)
// rear wall of the pocket, profile in (Y, Z)
lv_wall_profile = [
    [lv_ac_y_low, 0], [lv_ac_y_low, lv_step_z0], [lv_ac_y_top, lv_step_z1], [lv_ac_y_top, shell_h],
    [lv_y_top, shell_h], [lv_y_top, lv_step_z1 - lv_slope_drop],
    [lv_y_low, lv_step_z0 - lv_slope_drop], [lv_y_low, 0]
];
// the pocket's air space, profile in (Y, Z)
lv_void_profile = [
    [lv_y_low, floor_t], [lv_y_low, lv_step_z0 - lv_slope_drop], [lv_y_top, lv_step_z1 - lv_slope_drop],
    [lv_y_top, shell_h + 1], [fp_in + 1, shell_h + 1], [fp_in + 1, floor_t]
];

// Board placement (box coordinates)
crow_cx = dc_x_max - crow_edge_gap - (crow_hole_w / 2 + crow_boss_dia / 2);
crow_cz = floor_t + crow_bot_zone + crow_pcb_h / 2;   // v13.3: cable zone is above
crow_pcb_front_y = fp_in - crow_standoff_h;
crow_pcb_back_y  = crow_pcb_front_y - crow_pcb_t;
crow_usb_cy = crow_pcb_back_y - crow_usb_axis_behind_back;
crow_usb_cz = crow_cz - crow_usb_y;
function bx(x) = crow_cx + x;        // board x -> box X
function bz(y) = crow_cz - y;        // board y' -> box Z (connector edge up)

kp_bottom_z = shell_h - kp_body_z;

// Front posts on the mains side: [x0, width]. They stand in the intake gap,
// hs_clear in front of the heatsink, outside the span of the intake slots.
post_ac_y0 = hs_y0 + hs_dep_y + hs_clear;                    // = 127.6
post_ac_d  = fp_in - post_ac_y0;                             // = 9.4
intake_span = (intake_slot_count - 1) * intake_slot_gap + intake_slot_w;
fp_post_ac = [[wall_t, 9], [vent_center_x + intake_span / 2 + 0.5, lv_x0 - (vent_center_x + intake_span / 2 + 0.5)]];
fp_post_ac_sx = [wall_t + 4.5, (fp_post_ac[1][0] + lv_x0) / 2];    // panel-screw x in each post
lid_post_sx   = [wall_t + 4.5, fp_post_ac[1][0] + 4.5];            // lid-screw x in each post (clear of the KP200 faceplate corner)
fp_post_dc = [[lv_x0, 9], [dc_x_max - 9, 9]];                // low posts in the pocket
lid_post_y = fp_in - post_ac_d / 2;

// Lid screws. Posts: the two mains-side front posts.
lid_screws_post = [[lid_post_sx[0], lid_post_y], [lid_post_sx[1], lid_post_y]];
// Wall-hung bosses [x, y, wall dx, wall dy]: nothing stands on the floor.
cx_l = wall_t + corbel_off;  cx_r = dc_x_max - corbel_off;  cy_r = wall_t + corbel_off;
lid_corbels = [
    [cx_l, cy_r, -1, -1],                    // rear corner at the socket wall
    [cx_l, ssr_wire_band[1] + 6.4, -1, 0],   // socket wall, just in front of the SSR's AC wire band
    [82, cy_r, 0, -1],                       // rear wall, over the junction zone
    [cx_r, cy_r, 1, -1],                     // rear corner at the USB wall
    [cx_r, shelly_y0 - shelly_rib_t - boss_outer_dia / 2 - 2, 1, 0]   // USB wall, just behind the Shelly (it drops in past this boss)
];
// One boss in the corner of the USB wall and the pocket's upper wall; it
// grows out of the sloped part of that wall.
lid_slope_boss = [cx_r, lv_ac_y_top - boss_outer_dia / 2 + 1];
boss_positions = concat(lid_screws_post, [for (c = lid_corbels) [c[0], c[1]]], [lid_slope_boss]);

// Front-panel screws, [x, z] in box coordinates
fp_screws = [
    [fp_post_ac_sx[0], 12], [fp_post_ac_sx[0], shell_h - 15],
    [fp_post_ac_sx[1], 12], [fp_post_ac_sx[1], shell_h - 15],
    [fp_post_dc[0][0] + fp_post_dc[0][1] / 2, floor_t + fp_post_dc_h / 2],
    [fp_post_dc[1][0] + fp_post_dc[1][1] / 2, floor_t + fp_post_dc_h / 2]
];

crow_holes_xz = [for (sx = [-1, 1]) for (sy = [-1, 1]) [bx(sx * crow_hole_w / 2), bz(sy * crow_hole_h / 2)]];

kp_screw_positions = [
    [kp_center_x, kp_center_y - kp_screw_spacing / 2],
    [kp_center_x, kp_center_y + kp_screw_spacing / 2]
];
kp_front_reach = kp_center_y + kp_screw_spacing / 2 + kp_capscrew_offset + kp_capscrew_clear_dia / 2;   // front captive screw

max_y0 = lv_y_low + 0.5 + max_lip_t;         // board edge nearest the pocket's rear wall
max_board_z = floor_t + max_stand_h;          // board underside

// Cable-tie anchors: [x, y, rotation]. Three on the mains floor; v13.1 adds a
// fourth in the display pocket, in line with the thermocouple hole, as the
// thermocouple lead's strain relief (a tug on the lead from outside the box
// lands on the anchor, not on the MAX6675's screw terminals).
tc_anchor_x = dc_x_max - 5;          // tunnel along Y, 1 mm from the USB wall
tie_anchors = [[jz_x0 + 12, 20, 0], [jz_x0 + 44, 20, 0], [lv_x0 + 8, 84, 90], [tc_anchor_x, tc_gland_y, 0]];

// v13.4: 5 V module placement
psu_y1 = lv_ac_y_low - psu_back_gap;          // back face (pocket-wall side)
psu_y0 = psu_y1 - psu_h;                      // pin face
psu_z0 = floor_t + psu_rail_h;
psu_z1 = psu_z0 + psu_w;

vent_rear_edge = vent_center_y - (vent_slot_count - 1) * vent_slot_gap / 2 - vent_slot_w / 2;

echo("=== Compact bench enclosure v13.7 / X1C / NM-CYD-C5 2.8 front panel + KP200 and DROK meter in the lid + FILSHU inlet + 5-15R socket ===");
echo(str("Box: ", box_w, " x ", box_d, " x ", box_h, " mm; shell ", shell_h, "; DC bay interior ", dc_w, " mm"));
echo(str("CrowPanel centre X/Z ", crow_cx, "/", crow_cz, "; PCB X ", bx(-crow_pcb_w / 2), "-", bx(crow_pcb_w / 2),
         " Z ", bz(crow_pcb_h / 2), "-", bz(-crow_pcb_h / 2), "; PCB front Y ", crow_pcb_front_y));
echo(str("Window X ", bx(crow_win_x0), "-", bx(crow_win_x1), " Z ", crow_cz - crow_win_h / 2, "-", crow_cz + crow_win_h / 2));
echo(str("USB-C slot centre Y/Z ", crow_usb_cy, "/", crow_usb_cz));
echo(str("5 V module X ", psu_x0, "-", psu_x0 + psu_l, " Y ", psu_y0, "-", psu_y1, " Z ", psu_z0, "-", psu_z1, "; KP200 body bottom Z ", kp_bottom_z));
echo(str("Vent centre X/Y ", vent_center_x, "/", vent_center_y, "; rearmost slot edge Y ", vent_rear_edge));
echo(str("KP200 body bottom Z ", kp_bottom_z, "; heatsink top Z ", heatsink_top_z, "; SSR Z ", ssr_z0, "-", ssr_z0 + ssr_h_z));
echo(str("Pocket X ", lv_x0, "-", dc_x_max, "; depth ", lv_low_d, " at the floor, ", lv_top_d, " at the top; KP200 centre X/Y ", kp_center_x, "/", kp_center_y));
echo(str("DROK meter centre X/Y ", drok_center_x, "/", drok_center_y, "; cutout ", drok_cut_l, " x ", drok_cut_w,
         "; body bottom Z ", shell_h - drok_body_d));
echo(str("Lid screws: ", boss_positions));
echo(str("Mains posts X: ", fp_post_ac, "; depth ", post_ac_d));

assert(box_w <= 256 && box_d <= 256, "box exceeds X1C bed");
// --- pocket and display
assert(bx(-crow_hole_w / 2) - crow_boss_dia / 2 >= dc_x_min + 1, "CrowPanel boss hits the pocket side wall");
assert(bx(crow_pcb_w / 2) <= dc_x_max, "CrowPanel PCB hits USB wall");
assert(lv_top_d >= crow_standoff_h + crow_pcb_t + crow_back_depth + 4, "pocket too shallow for the display stack");
assert(floor_t + fp_post_dc_h <= bz(crow_pcb_h / 2) - 2, "pocket post hits board");
assert(bz(-crow_pcb_h / 2) + crow_cable_zone <= shell_h, "no cable room above the board");
assert(crow_hole_w / 2 - crow_boss_dia / 2 < crow_boss_inner && crow_boss_inner >= crow_lcm_x1 + 0.2 && crow_boss_inner >= -crow_lcm_x0 + 0.2, "standoff trim vs LCD module");
assert(max_y0 + max_pad_w + max_lip_t <= crow_pcb_back_y - crow_back_depth, "MAX6675 stand reaches under the display's cable zone");
assert(ctrl_slot_z1 + ctrl_slot_w / 2 <= lv_step_z0 - lv_slope_drop - 3, "control slot runs into the sloped wall");
assert(psu_z1 + 1.5 <= kp_bottom_z, "5 V module + tie strap hits the KP200 body");
assert(psu_x0 - psu_clear - psu_stop_t >= lv_x0 + 8 + 2.5 + 1, "5 V module end stop hits the tie anchor");
assert(psu_x0 + psu_l + psu_clear + psu_stop_t <= dc_x_max - shelly_t - 2 * shelly_clear - shelly_rib_t - 3, "5 V module end stop crowds the Shelly pocket");
assert(psu_y0 - psu_pin_zone >= wall_t + inlet_body_depth + inlet_wire_clearance_depth, "5 V module leads reach the inlet zone");
assert(tc_anchor_x + 4.5 <= dc_x_max && floor_t + tie_h <= tc_gland_z - tc_gland_dia / 2 - 1, "thermocouple anchor hits the USB wall or the hole");
assert(tc_gland_y + 2.5 <= fp_in - post_d - 1, "thermocouple anchor hits the pocket post");
// --- KP200 against the pocket walls and the lid edge
assert(kp_front_reach + 1 <= lv_ac_y_top, "KP200 front captive screw hits the pocket's upper wall");
assert(kp_center_y + kp_body_y / 2 + 2 <= lv_ac_y_low, "KP200 body hits the pocket's lower wall");
assert(kp_center_x - kp_body_x / 2 >= lv_x0 + 12, "no wiring channel left between the heatsink column and the KP200 body");
assert(kp_center_x + kp_wid_x / 2 <= cx_r - lid_screw_csk_dia / 2 - 1,
       "a USB-wall lid screw would be under the KP200 faceplate");
assert(norm([max(0, kp_center_x - kp_wid_x / 2 - lid_post_sx[1]), max(0, lid_post_y - (kp_center_y + kp_len_y / 2))]) >= lid_screw_csk_dia / 2 + 0.4,
       "the middle-post lid screw would be under the KP200 faceplate corner");
assert(kp_center_x - kp_wid_x / 2 >= lid_corbels[2][0] + lid_screw_csk_dia / 2 + 0.5, "the rear-middle lid screw would be under the KP200 faceplate");
assert(lid_corbels[4][1] + boss_outer_dia / 2 <= shelly_y0 - shelly_rib_t, "a lid-screw boss blocks the Shelly's drop-in path");
assert(lid_post_sx[1] - boss_pilot_dia / 2 - fp_post_ac[1][0] >= 2.2, "middle post: lid screw hole too close to the post's edge");
assert(shell_h - 15 + fp_pilot_dia / 2 + 3 <= shell_h - 0.2 - boss_pilot_depth, "front post: panel-screw hole runs into the lid-screw hole");
assert(kp_center_y - kp_len_y / 2 >= 2 && kp_center_y + kp_len_y / 2 <= fp_in, "KP200 faceplate overhangs the lid");
assert(kp_bottom_z >= inlet_center_z + inlet_cutout_h / 2 + 2, "KP200 body sits on the inlet's wiring");
// --- inlet, socket, Shelly
assert(inlet_center_z - inlet_cutout_h / 2 - inlet_clip_relief_extra_h >= floor_t + 0.2, "inlet clip relief cuts into the floor");
assert(inlet_center_x - inlet_face_w / 2 >= jz_x0 + 55, "junction zone narrower than 55 mm");
assert(inlet_center_x + inlet_face_w / 2 + 2 <= dc_x_max - shelly_t - 2 * shelly_clear - shelly_rib_t || wall_t + inlet_body_depth + inlet_wire_clearance_depth <= shelly_y0 - shelly_rib_t,
       "inlet wiring runs into the Shelly pocket");
assert(os_center_y + os_face / 2 + os_pocket_margin <= ssr_wire_band[0] - 2, "oven socket pocket runs into the SSR's AC wire band");
assert(shelly_y0 + shelly_w + 2 * shelly_clear + shelly_rib_t <= lv_ac_y_low - 0.5, "Shelly pocket hits the pocket's rear wall");
// --- heatsink, vents, posts
assert(hs_x0 - hs_clear >= wall_t + 3, "no room for the socket-side fence strip");
assert(hs_x0 + hs_len_x + hs_clear + fence_t <= lv_x0 - lv_wall_t + 0.5, "heatsink fence hits the pocket side wall");
assert(ssr_x0 - wall_t >= 11.5, "SSR AC end: less than 11.5 mm to the wall for the wires");
assert(shell_h - heatsink_top_z >= 5, "heatsink stack too tall for lid");
assert(post_ac_d >= fp_pilot_depth + 1.2 && post_d >= fp_pilot_depth + 1.2 && post_ac_d >= boss_pilot_dia + 2 * 2.4, "front posts too shallow for the screw holes");
assert(fp_post_ac[0][0] + fp_post_ac[0][1] <= vent_center_x - intake_span / 2 - 0.5, "socket-side post covers an intake slot");
assert(fp_post_ac[1][1] >= 9, "middle post too narrow for a screw hole");
assert(vent_rear_edge >= ssr_y0 + 3 + (shell_h - (ssr_z0 + ssr_h_z)) + 1,
       "rearmost lid slot gives a 45-degree probe line to the SSR terminal face");
assert(hs_y0 + hs_hold_y + hs_hold_t / 2 + 3 <= vent_rear_edge, "heatsink hold-down rib blocks a vent slot");
// --- DROK meter
assert(drok_center_x - drok_face_l / 2 >= cx_l + lid_screw_csk_dia / 2 - 3.2 && drok_center_y - drok_face_w / 2 >= cy_r + lid_screw_csk_dia / 2 + 1,
       "DROK meter face covers the rear lid screw at the socket wall");
assert(drok_center_y + drok_face_w / 2 + lid_screw_csk_dia / 2 + 1 <= lid_corbels[1][1], "DROK meter face covers the socket-wall lid screw");
assert(drok_center_x + drok_face_l / 2 + 2 <= kp_center_x - kp_wid_x / 2, "DROK meter face touches the KP200 faceplate");
assert(drok_center_y + drok_body_w / 2 + 1 <= hs_y0, "DROK meter body is over the heatsink");
assert(drok_center_y + drok_face_w / 2 + 3 <= hs_y0 + hs_hold_y - 10 - hs_hold_t, "DROK meter runs into the hold-down rib's buttresses");
assert(shell_h - drok_body_d - drok_wire_zone >= max(jz_h + floor_t, ssr_z0 + ssr_h_z) + 0.5,
       "DROK meter terminal zone hits the junction zone or the SSR wiring zone");
assert(drok_center_y - drok_cut_w / 2 >= 12, "less than 12 mm of lid behind the meter cutout");
// --- lid ribs
assert(kp_center_y - kp_screw_spacing / 2 - kp_capscrew_offset - kp_capscrew_clear_dia / 2 >= lid_rib_rear_y + lid_rib_t + 1,
       "rear lid rib is in the way of the KP200's rear captive screw");
assert(lid_rib_front_y >= lv_y_top + 1 && lid_rib_front_y + lid_rib_t + 1 <= crow_pcb_back_y - crow_back_depth,
       "front lid rib does not fit between the pocket's rear wall and the back of the board");
assert(shell_h - lid_rib_h >= lv_step_z1 - lv_slope_drop + 1, "front lid rib reaches the sloped part of the pocket wall");
assert(lid_corbels[2][0] + boss_outer_dia / 2 + 0.5 >= drok_center_x + drok_cut_l / 2 + 3, "rear lid rib runs into the meter cutout");

// ============================================================================
//  Top-level render
// ============================================================================
if (part == "bottom") bottom_shell();
else if (part == "lid") lid_printable();
else if (part == "front_panel") front_panel_print();
else if (part == "assembly") assembly_view();
else if (part == "assembly_open") { color("SteelBlue") bottom_shell(); color("DarkSlateGray") front_panel_installed(); component_previews(); }
else if (part == "keepouts") component_keepouts();
else if (part == "display_test_coupon") display_test_coupon();
else if (part == "iec_test_coupon") iec_test_coupon();
else if (part == "kp200_test_coupon") kp200_test_coupon();
else if (part == "oven_socket_coupon") oven_socket_coupon();
else if (part == "iec_trim_plate") iec_trim_plate();
else if (part == "drok_meter_coupon") drok_meter_coupon();
else if (part == "pilot_hole_coupon") pilot_hole_coupon();
else if (part == "max_adapter") max_adapter_print();
else if (part == "heatsink_frame") on_back(hf_y0) heatsink_frame();
else if (part == "heatsink_bar") translate([0, 0, -heatsink_top_z]) heatsink_bar();
else if (part == "side_bracket") translate([0, 0, -floor_t]) side_bracket();
else if (part == "shelly_tabs") translate([0, 0, sb_top + 3.2]) rotate([180, 0, 0]) { shelly_tab(0); shelly_tab(1); }
else if (part == "psu_post") translate([0, 0, -floor_t]) psu_post();
else if (part == "psu_clamp") translate([0, 0, pc_z0 + pc_t]) rotate([180, 0, 0]) psu_clamp();
else if (part == "wago_rack") translate([-wr_x0, -wr_y0, -floor_t]) wago_rack();
else if (part == "ct_base") translate([-ct_bx0, 0, -floor_t]) ct_base();
else if (part == "ct_jaw") translate([-ct_x0 - ct_dep, 0, -ct_z0]) ct_jaw();
else if (part == "ct_key") translate([-ct_key_x0, -ct_key_y0, -floor_t - 0.1]) ct_key();
else if (part == "ct_bar") translate([-ct_bx0, 0, ct_bar_z + ct_bar_h]) rotate([180, 0, 0]) ct_bar();
else if (part == "lead_clamp_base") translate([-tl_x0, 0, tl_y1]) rotate([-90, 0, 0]) lead_clamp_base();
else if (part == "lead_clamp_top") translate([0, 0, tl_x1]) rotate([0, 90, 0]) lead_clamp_top();
else if (part == "retainers") retainers();   // all add-ons, installed (used by verify_enclosure.py)

// ============================================================================
//  Bottom shell — floor, rear and side walls, pocket walls, posts. Open front.
//  Prints floor down. Every overhang is 45 degrees or steeper, or a bridge.
// ============================================================================
module bottom_shell() {
    difference() {
        union() {
            difference() {
                cube([box_w, fp_in, shell_h]);
                translate([wall_t, wall_t, floor_t])
                    cube([box_w - 2 * wall_t, fp_in, shell_h]);
            }

            lv_walls();

            // Front posts: full height on the mains side, low in the pocket
            for (p = fp_post_ac)
                translate([p[0], post_ac_y0, floor_t - eps]) cube([p[1], post_ac_d, inner_h - 0.2 + eps]);
            for (p = fp_post_dc)
                translate([p[0], fp_in - post_d, floor_t - eps]) cube([p[1], post_d, fp_post_dc_h + eps]);

            // Lid-screw bosses: hung from the walls, and one on the sloped wall
            for (c = lid_corbels) lid_corbel(c[0], c[1], c[2], c[3]);
            lid_slope_boss_solid(lid_slope_boss[0], lid_slope_boss[1]);

            heatsink_fence();
            shelly_pocket();
            psu_cradle();
            max_stand();
            for (a = tie_anchors) translate([a[0], a[1], floor_t - eps]) rotate([0, 0, a[2]]) tie_anchor();
        }

        // Lid-screw pilot holes
        for (p = boss_positions)
            translate([p[0], p[1], shell_h - 0.2 - boss_pilot_depth])
                cylinder(d = boss_pilot_dia, h = boss_pilot_depth + eps);

        // Front-panel pilot holes (horizontal, from the post front face)
        for (s = fp_screws)
            translate([s[0], fp_in + eps, s[1]])
                rotate([90, 0, 0]) cylinder(d = fp_pilot_dia, h = fp_pilot_depth + eps);

        // FILSHU inlet cutout + clip reliefs, rear wall
        translate([inlet_center_x, 0, inlet_center_z]) inlet_cut(wall_t);

        // NEMA 5-15R socket, socket wall
        oven_socket_cut();

        // Thermocouple hole, USB wall, into the pocket beside the MAX6675
        translate([box_w - wall_t - eps, tc_gland_y, tc_gland_z])
            rotate([0, 90, 0]) cylinder(d = tc_gland_dia, h = wall_t + 2 * eps);

        // USB-C cable slot, USB wall, on the CrowPanel's USB-C axis
        translate([box_w - wall_t - eps, crow_usb_cy - usb_slot_along_y / 2, crow_usb_cz - usb_slot_along_z / 2])
            cube([wall_t + 2 * eps, usb_slot_along_y, usb_slot_along_z]);

        // SSR control pass-through
        ctrl_slot();

        // Rubber-foot recesses
        for (x = [foot_inset, box_w - foot_inset])
            for (y = [foot_inset, fp_in - foot_inset])
                translate([x, y, -eps]) cylinder(d = foot_dia, h = foot_recess_depth + eps);
    }
}

// Extrude a (Y, Z) profile along X from x0 to x1.
module yz_extrude(x0, x1) {
    translate([x0, 0, 0]) rotate([90, 0, 90]) linear_extrude(x1 - x0) children();
}

// Pocket walls: the stepped rear wall and the side wall next to the heatsink.
module lv_walls() {
    yz_extrude(lv_x0 - lv_wall_t, dc_x_max + eps) polygon(lv_wall_profile);
    translate([lv_x0 - lv_wall_t, lv_ac_y_low, 0]) cube([lv_wall_t, fp_in - lv_ac_y_low, shell_h]);
}

// Slot for the SSR control cable through the pocket's lower rear wall.
module ctrl_slot() {
    hull()
        for (z = [ctrl_slot_z0 + ctrl_slot_w / 2, ctrl_slot_z1 - ctrl_slot_w / 2])
            translate([ctrl_slot_x, lv_ac_y_low - eps, z])
                rotate([-90, 0, 0]) cylinder(d = ctrl_slot_w, h = lv_wall_t + 2 * eps);
}

// Lid-screw boss hung from one or two walls (wx, wy: -1/0/1 = direction of the
// wall). Its underside rises from the wall at more than 45 degrees.
module lid_corbel(x, y, wx, wy) {
    top = shell_h - 0.2;
    r = boss_outer_dia / 2;
    drop = corbel_off + r + 1;           // how far below the boss the root starts
    hull() {
        translate([x, y, top - corbel_h]) cylinder(d = boss_outer_dia, h = corbel_h);
        if (wx != 0)
            translate([x + wx * corbel_off - (wx > 0 ? 0 : eps), y - r, top - corbel_h - drop])
                cube([eps, 2 * r, corbel_h + drop]);
        if (wy != 0)
            translate([x - r, y + wy * corbel_off - (wy > 0 ? 0 : eps), top - corbel_h - drop])
                cube([2 * r, eps, corbel_h + drop]);
        // in a corner the root runs further down the corner itself, so the
        // underside between the two walls is a slope, not a flat ceiling
        if (wx != 0 && wy != 0)
            translate([x + wx * corbel_off - (wx > 0 ? 0 : eps), y + wy * corbel_off - (wy > 0 ? 0 : eps), top - corbel_h - 2 * drop])
                cube([eps, eps, corbel_h + 2 * drop]);
    }
}

// Lid-screw boss in the corner of the USB wall and the pocket's upper wall.
// A D-shaped column from which everything on the pocket side of the stepped
// wall's mid-plane is removed: what is left grows out of the 45-degree part.
module lid_slope_boss_solid(x, y) {
    r = boss_outer_dia / 2;
    cut = [for (p = lv_void_profile) [p[0] - lv_wall_t / 2, p[1]]];
    difference() {
        translate([0, 0, lv_step_z0])
            linear_extrude(shell_h - 0.2 - lv_step_z0)
                hull() {
                    translate([x, y]) circle(r);
                    translate([x - r, y]) square([dc_x_max + eps - (x - r), lv_ac_y_top + lv_wall_t / 2 - y]);
                }
        yz_extrude(lv_x0 - lv_wall_t - 1, box_w + 1) polygon(cut);
    }
}

// v13.4: cradle for the 5 V module. Two rails under its ends (the tie runs
// under the module between them) and an end stop at each end. The rails stop
// short of the pin face so a solder joint can't rest on them.
module psu_cradle() {
    xa = psu_x0 - psu_clear; xb = psu_x0 + psu_l + psu_clear;
    for (x = [xa + 2, xb - 2 - psu_rail_w])
        translate([x, psu_y0 + 2, floor_t - eps]) cube([psu_rail_w, psu_h - 2, psu_rail_h + eps]);
    for (x = [xa - psu_stop_t, xb])
        translate([x, psu_y0 + 3, floor_t - eps]) cube([psu_stop_t, psu_h - 3, psu_stop_h + eps]);
}

// Cable-tie anchor: a 5 x 3 mm tunnel under a 2 mm bar.
module tie_anchor() {
    translate([-4.5, -2.5, 0]) difference() {
        cube([9, 5, tie_h + eps]);
        translate([2, -eps, -eps]) cube([5, 5 + 2 * eps, tie_h - 2 + 2 * eps]);
    }
}

// MAX6675 stand (v13.2): one column under the board's middle, side lips on
// top, and a tunnel for the cable tie just under the top (a 5 mm bridge).
// Fits modules 25..32.5 mm long and up to 16 mm wide, header pins up or down.
module max_stand() {
    yo = max_y0 - max_lip_t;                     // outer edge
    wo = max_pad_w + 2 * max_lip_t;
    difference() {
        union() {
            translate([max_pad_x0, yo, floor_t - eps]) cube([max_pad_len, wo, max_stand_h + eps]);
            for (y = [yo, yo + wo - max_lip_t])
                translate([max_pad_x0, y, floor_t]) cube([max_pad_len, max_lip_t, max_stand_h + max_lip_h]);
        }
        translate([max_pad_x0 + (max_pad_len - max_tie_w) / 2, yo - 1, max_board_z - 2 - max_tie_h])
            cube([max_tie_w, wo + 2, max_tie_h]);
    }
}

// ============================================================================
//  MAX6675 screw adapter (v13.5), installed coordinates. Prints on its back
//  (the face toward the pocket's rear wall); the front strap is a 10.5 mm bridge.
// ============================================================================
ma_hole_x = ma_end_x - ma_hole_from_end;
ma_x0 = ma_end_x - ma_brd_l - 0.5;                       // free end, under the header
ma_col_x0 = max_pad_x0; ma_col_x1 = max_pad_x0 + max_pad_len;
ma_x1 = ma_col_x1 + ma_gap + ma_skirt_t;
ma_slab_z0 = max_board_z + max_lip_h + 0.3;              // over the stand's lips
ma_slab_z1 = ma_slab_z0 + 3.5;
ma_hole_z = ma_slab_z1 + ma_lip_gap / 2;
ma_top_z = ma_hole_z + ma_lip_gap / 2 + 1.6;
ma_ped_y = ma_back_y + ma_plate_t + ma_ped_h;            // the board's back face
ma_col_yo = max_y0 - max_lip_t; ma_col_y1 = max_y0 + max_pad_w + max_lip_t;   // column depth
ma_strap_y0 = ma_col_y1 + 0.2;
ma_front_y = ma_strap_y0 + ma_strap_t;

assert(ma_ped_y + ma_brd_h <= crow_pcb_back_y - crow_back_depth, "MAX6675 terminal block reaches the back of the display");
assert(ma_top_z <= lv_step_z0 - lv_slope_drop - 1, "MAX6675 adapter hits the sloped wall");
assert(ma_front_y <= 129.5 - 0.5, "MAX6675 adapter strap hits the display's buttons");
assert(dc_x_max - ma_end_x >= 20, "no room for the thermocouple's fork lugs");

module max_adapter() {
    difference() {
        union() {
            // back plate
            translate([ma_x0, ma_back_y, ma_slab_z0]) cube([ma_x1 - ma_x0, ma_plate_t, ma_top_z - ma_slab_z0]);
            // lower lip = shelf, full length; upper lip
            translate([ma_x0, ma_back_y, ma_slab_z0]) cube([ma_x1 - ma_x0, ma_plate_t + ma_ped_h + ma_lip_h, ma_slab_z1 - ma_slab_z0]);
            translate([ma_x0, ma_back_y, ma_hole_z + ma_lip_gap / 2]) cube([ma_x1 - ma_x0, ma_plate_t + ma_ped_h + ma_lip_h, 1.6]);
            // pedestal round the hole, between the chip side and the terminal block's solder tails
            translate([ma_hole_x - 9, ma_back_y, ma_slab_z0]) cube([14, ma_plate_t + ma_ped_h, ma_top_z - ma_slab_z0]);
            // edge strips behind the terminal block: take the screwdriver's push
            for (z = [ma_slab_z1, ma_hole_z + 6.7])
                translate([ma_hole_x, ma_back_y, z]) cube([ma_x1 - ma_hole_x, ma_plate_t + ma_ped_h, ma_lip_gap / 2 - 6.7]);
            // saddle: roof, plug between the stand's lips, side skirts, front strap
            translate([ma_col_x0 - ma_gap - ma_skirt_t, ma_back_y, ma_slab_z0])
                cube([max_pad_len + 2 * (ma_gap + ma_skirt_t), ma_front_y - ma_back_y, ma_slab_z1 - ma_slab_z0]);
            yz_extrude(ma_col_x0, ma_col_x1) let (h = ma_slab_z0 - max_board_z, a = max_y0 + 0.2)      // 45 degrees on the side that prints first
                polygon([[a, ma_slab_z0 + eps], [a, ma_slab_z0], [a + h, max_board_z], [a + max_pad_w - 0.4, max_board_z], [a + max_pad_w - 0.4, ma_slab_z0 + eps]]);
            for (x = [ma_col_x0 - ma_gap - ma_skirt_t, ma_col_x1 + ma_gap]) {
                translate([x, ma_back_y, ma_skirt_z0]) cube([ma_skirt_t, ma_col_y1 - ma_back_y, ma_slab_z0 - ma_skirt_z0 + eps]);
                translate([x, ma_back_y, ma_strap_z0]) cube([ma_skirt_t, ma_front_y - ma_back_y, ma_slab_z0 - ma_strap_z0 + eps]);
            }
            translate([ma_col_x0 - ma_gap - eps, ma_strap_y0, ma_strap_z0])
                cube([max_pad_len + 2 * ma_gap + 2 * eps, ma_strap_t, ma_slab_z0 - ma_strap_z0 + eps]);
            // thin foot under the strap: closes the ring round the lock screw, 0.4 behind the speaker jack
            // (it spans the skirts too, so it is anchored at both ends when it is bridged in the print)
            translate([ma_col_x0 - ma_gap - ma_skirt_t, ma_col_y1 - eps, 20.6])
                cube([ma_skirt_t, 126.25 - ma_col_y1 + eps, ma_strap_z0 - 20.6 + eps]);
            translate([ma_col_x1 + ma_gap, ma_col_y1 - eps, 20.6])
                cube([ma_skirt_t, 126.25 - ma_col_y1 + eps, ma_strap_z0 - 20.6 + eps]);
            translate([ma_col_x0 - ma_gap - eps, ma_strap_y0, 20.6])
                cube([max_pad_len + 2 * ma_gap + 2 * eps, 126.25 - ma_strap_y0, ma_strap_z0 - 20.6 + eps]);
        }
        // windows behind the terminal block's and the header's solder tails
        translate([ma_hole_x + 6, ma_back_y - eps, ma_hole_z - 6.4]) cube([10, ma_plate_t + 2 * eps, 12.8]);
        translate([ma_x0 - eps, ma_back_y - eps, ma_hole_z - 6.8]) cube([5, ma_plate_t + ma_ped_h + eps, 13.6]);
        // board screw (M3 x 6 pan head): it cuts its thread into both sides of a
        // slot, so the hole may sit up to ma_adj[0] / ma_adj[1] either side of the estimate
        hull() for (d = [-ma_adj[0], ma_adj[1]]) translate([ma_hole_x + d, ma_back_y - eps, ma_hole_z]) rotate([-90, 0, 0]) cylinder(d = ma_slot_w, h = 10);
        // lock screw: M3 x 10 countersunk through the strap into the stand's tunnel.
        // The strap is a bridge, so the hole starts above a one-layer skin the screw pierces.
        translate([(ma_col_x0 + ma_col_x1) / 2, ma_strap_y0 + 0.2, ma_lock_z]) rotate([-90, 0, 0]) cylinder(d = 2.7, h = 10);
        translate([(ma_col_x0 + ma_col_x1) / 2, ma_front_y - 1.7, ma_lock_z]) rotate([-90, 0, 0]) cylinder(d1 = 3, d2 = 6.4, h = 1.7 + eps);
    }
}
module max_adapter_print() { translate([-ma_x0, ma_top_z, -ma_back_y]) rotate([90, 0, 0]) max_adapter(); }

// ============================================================================
//  Mains-side retainers (v13.5), installed coordinates
// ============================================================================
function hf_x(i) = vent_center_x - (intake_slot_count - 1) * intake_slot_gap / 2 + i * intake_slot_gap;
hf_top = heatsink_top_z - hf_top_gap;
hf_y1 = fp_in - 0.3;
hf_sy = (hf_y0 + hf_y1) / 2;

// Frame in the intake gap in front of the heatsink. Its tabs reach into the
// front panel's intake slots, so it cannot rise; its uprights stop the
// heatsink tipping forward. Prints on its rear face, tabs up.
// v13.7: the legs are 2.8 wide and stand in the 3 mm webs between two slots, so
// no slot is covered; only the hooks take the top 3 mm of two of the eleven.
module heatsink_frame() {
    xa = hf_x(hf_slot_i[0]) - hf_w / 2; xb = hf_x(hf_slot_i[1]) + hf_w / 2;
    d = hf_y1 - hf_y0;
    difference() {
        union() {
            for (k = [0, 1]) let (x = hf_x(hf_slot_i[k]), sg = k == 0 ? 1 : -1, xl = x + sg * intake_slot_gap / 2) {
                translate([xl - 1.4, hf_y0, floor_t + 0.1]) cube([2.8, d, hf_top - floor_t - 0.1]);     // leg
                translate([x - hf_w / 2, hf_y0, hf_top - 10]) cube([hf_w, d, 10]);                      // screw block
                translate([min(x - 1.25, xl), hf_y0, intake_z1 - 3.3]) cube([1.25 + intake_slot_gap / 2, d, 3]);
                translate([x - 1.25, hf_y1 - eps, intake_z1 - 3.3]) cube([2.5, 2.8, 3]);                // hook in the slot
            }
            translate([xa, hf_y0, floor_t + 0.1]) cube([xb - xa, d, 2.7]);          // below the slots
            translate([xa, hf_y0, hf_top - 8]) cube([xb - xa, 5, 8]);                // above them
        }
        for (i = hf_slot_i) translate([hf_x(i), hf_sy, hf_top - 9]) cylinder(d = add_pilot, h = 9 + eps);
    }
}
module heatsink_bar() {
    xa = hf_x(hf_slot_i[0]) - hf_w / 2; xb = hf_x(hf_slot_i[1]) + hf_w / 2;
    difference() {
        translate([xa, hf_y0 - 0.8 - hf_bar_reach, heatsink_top_z]) cube([xb - xa, hf_y1 - hf_y0 + 0.8 + hf_bar_reach, hf_bar_t]);
        for (i = hf_slot_i) translate([hf_x(i), hf_sy, heatsink_top_z]) csk_hole(hf_bar_t);
    }
}
// M3 countersunk clearance hole through a plate of thickness t, head at the top
module csk_hole(t) {
    translate([0, 0, -eps]) cylinder(d = 3.4, h = t + 2 * eps);
    translate([0, 0, t - 1.7]) cylinder(d1 = 3.4, d2 = 6.6, h = 1.7 + eps);
}

pc_z0 = psu_z1 + pc_z0_gap;
sh_top = floor_t + shelly_h;
sb_top = sh_top + 0.5;      // the case is 37 +/- 0.5 tall
sb_a = [shelly_y0 + 0.5, 68]; sb_b = [91, shelly_y0 + shelly_w + 2 * shelly_clear - 0.5];

// Bracket between the 5 V module's end stop and the Shelly's pocket
module side_bracket() {
    difference() {
        union() {
            translate([sb_x0, sb_a[0], floor_t]) cube([sb_x1 - sb_x0, lv_ac_y_low - 0.3 - sb_a[0], 8]);
            // arm over the Wago rack's foot; both faces of the joint are 45 degrees
            yz_extrude(sb_xa, sb_x1) polygon([[sb_a[0] + eps, 5], [sb_a[0] - 10, 15], [sb_a[0] + eps, 15]]);
            translate([sb_xa, sb_a[0], floor_t]) cube([sb_x1 - sb_xa, pc_y1 - sb_a[0], pc_z0 - floor_t]);
            for (c = [sb_a, sb_b]) {
                translate([sb_x0, c[0], floor_t]) cube([sb_x1 - sb_x0, c[1] - c[0], sb_top - floor_t]);
                // above the pocket's lip the column widens toward the Shelly
                hull() {
                    translate([sb_x1 - 0.1, c[0], 12]) cube([0.1, c[1] - c[0], sb_top - 12]);
                    translate([sb_x1 - 0.1, c[0], 14.6]) cube([2.4, c[1] - c[0], sb_top - 14.6]);
                }
            }
        }
        translate([rk_sx, rk_sy, 5]) csk_hole(10);
        for (c = [sb_a, sb_b]) translate([sb_tab_x, (c[0] + c[1]) / 2, sb_top - 9]) cylinder(d = add_pilot, h = 9 + eps);
        translate([158, (pc_y0 + pc_y1) / 2, pc_z0 - 9]) cylinder(d = add_pilot, h = 9 + eps);
    }
}
sb_tab_x = 160;
// Retainer over one end of the Shelly; side = 0 (rear end) or 1 (front end)
// From Shelly's own product image, scaled to its 42 mm width: the grey terminal
// block stops 3.1 mm short of each side of the case, which leaves a solid red
// shoulder there. The finger rests on that shoulder; the first wire entry starts
// about 3.8 mm in. The screw slot moves it 1 mm either way, the lip along the
// bracket stops it turning.
sh_shoulder = 3.1; tab_finger = 2.8; tab_adj = 1;
module shelly_tab(side) {
    c = side == 0 ? sb_a : sb_b;
    y = side == 0 ? c[0] : c[1] - tab_finger;
    difference() {
        union() {
            translate([sb_x0 - 1.9, c[0], sb_top]) cube([sb_x1 + 2.3 - sb_x0 + 1.9, c[1] - c[0], 3.2]);
            translate([sb_x0, y, sb_top]) cube([dc_x_max - 4 - sb_x0, tab_finger, 3.2]);
            translate([sb_x0 - 1.9, c[0], sb_top - 3]) cube([1.6, c[1] - c[0], 3 + eps]);
        }
        hull() for (d = [-tab_adj, tab_adj]) translate([sb_tab_x, (c[0] + c[1]) / 2 + d, sb_top - eps]) cylinder(d = 3.4, h = 4);
        hull() for (d = [-tab_adj, tab_adj]) translate([sb_tab_x, (c[0] + c[1]) / 2 + d, sb_top + 1.5]) cylinder(d1 = 3.4, d2 = 6.6, h = 1.7 + eps);
    }
}
module psu_post() {
    xl = 94.4;              // clears the heatsink fence while the tongue goes in from the left
    difference() {
        union() {
            translate([xl, pc_y0, floor_t]) cube([104.9 - xl, pc_y1 - pc_y0, pc_z0 - floor_t]);
            translate([xl, pc_y1 - eps, floor_t]) cube([97.2 - xl, 7.2, 14]);
            translate([97.2 - eps, 82.4, floor_t]) cube([4.5, 3.4, tg_h]);
        }
        translate([pc_sx, (pc_y0 + pc_y1) / 2, pc_z0 - 9]) cylinder(d = add_pilot, h = 9 + eps);
        // the tongue fills the anchor's tunnel, so tie the wires here instead
        translate([xl - 1, pc_y0 + 2.2, 12]) cube([20, 2.2, 4.4]);
    }
}
module psu_clamp() {
    xm = psu_x0 + psu_l / 2;
    difference() {
        union() {
            translate([pc_x0, pc_y0, pc_z0]) cube([sb_x1 - pc_x0, pc_y1 - pc_y0, pc_t]);
            translate([xm - pc_tw / 2, pc_y0, pc_z0]) cube([pc_tw, lv_ac_y_low - 0.3 - pc_y0, pc_t]);
            translate([xm - pc_tw / 2, psu_y0 - 0.3 - pc_tt, floor_t + 4]) cube([pc_tw, pc_tt, pc_z0 - floor_t - 4 + eps]);
            translate([xm - pc_tw / 2, psu_y1 + 0.3, floor_t + 4]) cube([pc_tw, pc_tt - 0.1, pc_z0 - floor_t - 4 + eps]);
        }
        translate([pc_sx, (pc_y0 + pc_y1) / 2, pc_z0]) csk_hole(pc_t);
        translate([158, (pc_y0 + pc_y1) / 2, pc_z0]) csk_hole(pc_t);
    }
}

rk_sx = 157.7; rk_sy = 53;     // screw joining bracket and rack
// Wago rack: three 221-415 side by side and one 221-413 in front of them, each on
// its back edge with the wire entries up, under a snap lip. Prints as it stands.
wr_x1 = wr_x0 + wr_wall + 3 * wr_bay_t + 2 * wr_shelf + wr_wall;
wr_y1 = wr_y0 + 2 * wr_wall + wr_w5;                 // front of the 221-415 block
wr_y2 = wr_y1 + wr_bay_t + wr_wall;                  // front of the 221-413 bay
wr_top = wr_z0 + wr_d + 1.6;
wr_x3 = wr_x1 - wr_wall - wr_w3;                     // 221-413 bay
// bay: w along the row of entries, thickness t, mouth up. The middle 14 mm of the
// low-t wall carries a snap lip: the mouth is 8.0 there for an 8.4 thick Wago, and
// the 1.4-1.6 wall flexes to let it in and out.
module wago_bay(w) {
    cube([wr_bay_t, w, wr_d]);
    for (y = [-eps, w / 2 + 7]) translate([0, max(y, 0), wr_d - eps]) cube([wr_bay_t, w / 2 - 7, 3]);
    hull() {
        translate([0, 0, wr_d - eps]) cube([wr_bay_t, w, eps]);
        translate([wr_lip, 0, wr_d + wr_lip]) cube([wr_bay_t - wr_lip, w, eps]);
    }
    hull() {
        translate([wr_lip, 0, wr_d + wr_lip]) cube([wr_bay_t - wr_lip, w, eps]);
        translate([0, 0, wr_d + 2 * wr_lip]) cube([wr_bay_t, w, eps]);
    }
}
module wago_rack() {
    difference() {
        union() {
            translate([wr_x0, wr_y0, floor_t]) cube([wr_x1 - wr_x0, wr_y1 - wr_y0, wr_top - floor_t]);
            translate([wr_x3 - wr_wall, wr_y1 - wr_wall, floor_t]) cube([wr_w3 + 2 * wr_wall, wr_y2 - wr_y1 + wr_wall, wr_top - floor_t]);
            // foot under the bracket's arm
            yz_extrude(sb_xa, sb_x1) polygon([[wr_y2 - eps, floor_t], [57, floor_t], [57, 6.2], [sb_a[0] - 9.7, 14.9 - 0.3], [wr_y2 - eps, 14.6]]);
        }
        for (k = [0 : 2]) translate([wr_x0 + wr_wall + k * (wr_bay_t + wr_shelf), wr_y0 + wr_wall, wr_z0]) wago_bay(wr_w5);
        translate([wr_x3 + wr_w3, wr_y1, wr_z0]) rotate([0, 0, 90]) wago_bay(wr_w3);
        translate([rk_sx, rk_sy, floor_t + 0.6]) cylinder(d = add_pilot, h = 12);
    }
    // uprights under the two lid-screw bosses on the USB wall: the rack can't lift
    difference() {
        union() {
            translate([wr_x1 - eps, wr_y0, floor_t]) cube([dc_x_max - 0.3 - wr_x1, 8, 57]);
            translate([176.7, wr_y2 - eps, floor_t]) cube([dc_x_max - 0.3 - 176.7, 53.8 - wr_y2, 57]);
        }
        for (c = [lid_corbels[3], lid_corbels[4]]) translate([0, 0, -0.35]) lid_corbel(c[0], c[1], c[2], c[3]);
    }
}

// CT mount. Put together on the bench: CT between post and jaw, bar through its
// window, wire on top of the bar, CT closed; then lowered in and screwed from below.
ct_bx0 = 37; ct_bx1 = 95;
ct_by0 = 7.5; ct_by1 = 36.5;
ct_key_x0 = 76; ct_key_y0 = 10; ct_key_sx = 90.6;
module ct_base() {
    difference() {
        union() {
            translate([ct_bx0, ct_by0, floor_t]) cube([ct_bx1 - ct_bx0, ct_by1 - ct_by0, ct_z0 - floor_t]);
            translate([ct_bx0, ct_by0, floor_t]) cube([ct_x0 - ct_bx0, ct_by1 - ct_by0, ct_post_top - floor_t]);
            // over the key: past the deepest CT, and wide enough that its roof is a bridge
            // between the slab on both sides of the key's channel
            translate([86.8, ct_by0, floor_t]) cube([ct_bx1 - 86.8, 18.7 - ct_by0, 12.3]);
        }
        // the CT's own leads leave through the post
        translate([ct_bx0 - 1, ct_yc - 6, floor_t - 1]) cube([ct_x0 - ct_bx0 + 1 + eps, 12, 11.8]);
        // room for the two anchors, 5.5 further back while the base is lowered in
        for (a = [tie_anchors[0], tie_anchors[1]])
            translate([a[0] - 4.9, a[1] - 2.5 - 5.9, floor_t - 1]) cube([9.8, 5 + 0.2 + 5.9, 11.8]);     // same roof as the lead notch
        // the key's way in, behind the second anchor
        translate([ct_key_x0 - 0.9, ct_key_y0 - 0.2, floor_t - 1]) cube([10.1, 7.7, 10]);
        translate([ct_key_x0, ct_key_y0 - 0.2, floor_t - 1]) cube([30, 7.7, ct_z0 - floor_t + 1]);
        // key screw; a one-layer skin closes it where the roof over the key is bridged
        translate([ct_key_sx, 13, ct_z0 + 2.4]) cylinder(d = 3.4, h = 10);
        translate([ct_key_sx, 13, floor_t + 10.3]) cylinder(d = 6.8, h = 5);
        yz_extrude(86, ct_bx1 + 1) polygon([[ct_key_y0 - 0.2, ct_z0 - 1], [ct_key_y0 - 0.2, ct_z0], [ct_key_y0 + 2, ct_z0 + 2.2],
            [ct_key_y0 + 5.3, ct_z0 + 2.2], [ct_key_y0 + 7.5, ct_z0], [ct_key_y0 + 7.5, ct_z0 - 1]]);
        translate([ct_key_sx, 13, floor_t + 10.3 - 1.7]) cylinder(d1 = 3.4, d2 = 6.6, h = 1.7 + eps);
        translate([ct_bx0 + 3.75, ct_yc, ct_post_top - 11]) cylinder(d = add_pilot, h = 11 + eps);
        hull() for (d = [ct_dep_min, ct_dep_max]) translate([ct_x0 + d + ct_jaw_s, ct_slot_y, floor_t - 1]) cylinder(d = 3.4, h = 10);
        hull() for (d = [ct_dep_min, ct_dep_max]) translate([ct_x0 + d + ct_jaw_s, ct_slot_y, floor_t - eps]) {
            cylinder(d = 6.8, h = 0.4);
            translate([0, 0, 0.4 - eps]) cylinder(d1 = 6.8, d2 = 3.4, h = 1.7);
        }
    }
    // tongues into the anchors' tunnels
    for (a = [tie_anchors[0], tie_anchors[1]])
        translate([a[0] - tg_w / 2, a[1] - 2.4, floor_t]) cube([tg_w, 5.4, tg_h]);
}
// Slides in behind the second anchor from the inlet side, then one screw from above
module ct_key() {
    difference() {
        translate([ct_key_x0, ct_key_y0, floor_t + 0.1]) cube([ct_bx1 - ct_key_x0, 7.3, ct_z0 - floor_t - 0.2]);
        translate([ct_key_sx, 13, floor_t]) cylinder(d = add_pilot, h = 10);
    }
}
module ct_jaw(dep = ct_dep) {
    x = ct_x0 + dep;
    difference() {
        translate([x, 17.7, ct_z0]) cube([ct_jaw_l, 17.3, ct_post_top - ct_z0]);
        // steps over the key's block when it is slid right out
        yz_extrude(x - 1, x + ct_jaw_l + 1) polygon([[17, ct_z0 - 1], [19, ct_z0 - 1], [19, 15.8], [17, 17.8]]);
        translate([x + ct_jaw_s, ct_slot_y, ct_z0 - eps]) cylinder(d = add_pilot, h = 7);
        translate([x + ct_jaw_s, ct_yc, ct_post_top - 11]) cylinder(d = add_pilot, h = 11 + eps);
    }
}
module ct_bar() {
    difference() {
        translate([ct_bx0, ct_yc, ct_bar_z]) rotate([90, 0, 90]) linear_extrude(ct_bx1 - ct_bx0) intersection() {
            translate([0, ct_bar_r]) circle(ct_bar_r, $fn = 96);
            translate([-ct_bar_w / 2, 0]) square([ct_bar_w, ct_bar_h]);
        }
        translate([ct_bx0 + 3.75, ct_yc, ct_bar_z]) csk_hole(ct_bar_h);
        for (k = [0, 1]) hull() for (d = [ct_dep_min, ct_dep_max]) translate([ct_x0 + d + ct_jaw_s, ct_yc, ct_bar_z]) {
            if (k == 0) translate([0, 0, -eps]) cylinder(d = 3.4, h = ct_bar_h + 2 * eps);
            else translate([0, 0, ct_bar_h - 1.7]) cylinder(d1 = 3.4, d2 = 6.6, h = 1.7 + eps);
        }
    }
}
// Probe lead clamp, on the anchor inside the thermocouple hole. The base's tongue
// slides into the anchor's tunnel from the front; the top stands on the floor
// behind the anchor (so the base cannot slide back out) and one screw squeezes
// the braided lead, 3 to 5 mm, between two V grooves.
tl_x0 = 170; tl_x1 = 180.6; tl_y0 = 113.3; tl_y1 = 123.7;
tl_z = 13; tl_v = 2.2; tl_g = 0.55; tl_t = 4.2; tl_sx = 175.3; tl_sy = 121.2;
module tl_groove() { yz_extrude(tl_x0 - 1, tl_x1 + 1) translate([tc_gland_y, 0]) rotate(45) square(tl_v * sqrt(2), center = true); }
module lead_clamp_base() {
    difference() {
        union() {
            translate([tl_x0, tl_y0, floor_t + tie_h + 0.2]) cube([tl_x1 - tl_x0, tl_y1 - tl_y0, tl_z - floor_t - tie_h - 0.2]);
            translate([tl_x0, tc_gland_y + 2.7, floor_t + 0.1]) cube([tl_x1 - tl_x0, tl_y1 - tc_gland_y - 2.7, tl_z - floor_t - 0.1]);
            translate([tc_anchor_x - tg_w / 2, 115.5, floor_t + 0.1]) cube([tg_w, 3.5, tg_h]);
        }
        translate([0, 0, tl_z]) tl_groove();
        translate([tl_sx, tl_sy, tl_z - 9]) cylinder(d = add_pilot, h = 9 + eps);
    }
}
module lead_clamp_top() {
    difference() {
        union() {
            translate([tl_x0, 109.8, tl_z + tl_g]) cube([tl_x1 - tl_x0, 124.6 - 109.8, tl_t]);
            translate([tl_x0, 109.8, floor_t + 0.1]) cube([tl_x1 - tl_x0, 3.2, tl_z + tl_g - floor_t]);
        }
        translate([0, 0, tl_z + tl_g]) tl_groove();
        translate([tl_sx, tl_sy, tl_z + tl_g]) csk_hole(tl_t);
    }
}
// Every add-on screw: head position, driver from "up" or "front". Read by verify_enclosure.py
for (d = [
    ["CT bar into the post", ct_bx0 + 3.75, ct_yc, ct_bar_z + ct_bar_h, "up", "M3x16 csk"],
    ["CT bar into the jaw", ct_x0 + ct_dep + ct_jaw_s, ct_yc, ct_bar_z + ct_bar_h, "up", "M3x16 csk"],
    ["CT key", ct_key_sx, 13, floor_t + 10.3, "up", "M3x10 csk"],
    ["Wago rack to side bracket", rk_sx, rk_sy, 15, "up", "M3x10 csk"],
    ["Shelly retainer, rear", sb_tab_x, (sb_a[0] + sb_a[1]) / 2, sb_top + 3.2, "up", "M3x10 csk"],
    ["Shelly retainer, front", sb_tab_x, (sb_b[0] + sb_b[1]) / 2, sb_top + 3.2, "up", "M3x10 csk"],
    ["5 V clamp to its post", pc_sx, (pc_y0 + pc_y1) / 2, pc_z0 + pc_t, "up", "M3x10 csk"],
    ["5 V clamp to the bracket", 158, (pc_y0 + pc_y1) / 2, pc_z0 + pc_t, "up", "M3x10 csk"],
    ["heatsink bar 1", hf_x(hf_slot_i[0]), hf_sy, heatsink_top_z + hf_bar_t, "up", "M3x10 csk"],
    ["heatsink bar 2", hf_x(hf_slot_i[1]), hf_sy, heatsink_top_z + hf_bar_t, "up", "M3x10 csk"],
    ["probe lead clamp", tl_sx, tl_sy, tl_z + tl_g + tl_t, "up5", "M3x10 csk"],
    ["MAX6675 adapter lock", (ma_col_x0 + ma_col_x1) / 2, ma_front_y, ma_lock_z, "front", "M3x10 csk"],
    ["MAX6675 board", ma_hole_x, ma_ped_y + ma_brd_t + 2.6, ma_hole_z, "front", "M3x6 pan"],
]) echo(str("DRV|", d[0], "|", d[1], "|", d[2], "|", d[3], "|", d[4], "|", d[5]));
module retainers() {
    lead_clamp_base(); lead_clamp_top();
    max_adapter(); heatsink_frame(); heatsink_bar(); side_bracket(); shelly_tab(0); shelly_tab(1);
    psu_post(); psu_clamp(); wago_rack(); ct_base(); ct_jaw(); ct_bar(); ct_key();
}
module on_back(y) { translate([0, 0, -y]) rotate([90, 0, 0]) children(); }

// ============================================================================
//  Front panel — modelled in PRINT coordinates: u = box X, v = box Z,
//  w = depth from the OUTER face (outer face on the bed at w = 0).
//  Installed: translate([0, box_d, 0]) rotate([90, 0, 0]) front_panel_print()
//  (a proper rotation, not a mirror: (u, v, w) -> (u, box_d - w, v)).
// ============================================================================
module front_panel_print() {
    difference() {
        union() {
            cube([box_w, shell_h, fp_t]);
            // CrowPanel standoffs
            for (p = crow_holes_xz)
                translate([p[0], p[1], fp_t - eps]) crow_boss(crow_standoff_h + eps, p[0]);
        }

        // Display window (touch active area) with a 45-degree outer chamfer
        crow_window_cut(fp_t);
        for (p = crow_holes_xz) translate([p[0], p[1], 0]) crow_pilot();

        // Panel screws, countersunk on the outer face
        for (s = fp_screws) {
            translate([s[0], s[1], -eps]) cylinder(d = fp_screw_clear, h = fp_t + 2 * eps);
            translate([s[0], s[1], -eps])
                cylinder(d1 = fp_screw_csk, d2 = fp_screw_clear, h = (fp_screw_csk - fp_screw_clear) / 2 + eps);
        }

        // Top outer edge: 45-degree chamfer for the lid's retaining bead
        translate([-eps, shell_h, 0]) rotate([0, 90, 0])
            linear_extrude(box_w + 2 * eps) polygon([[eps, eps], [eps, -fp_top_chamfer], [-fp_top_chamfer, eps]]);

        // Intake slots in front of the heatsink
        span = (intake_slot_count - 1) * intake_slot_gap;
        for (i = [0 : intake_slot_count - 1])
            translate([vent_center_x - span / 2 + i * intake_slot_gap - intake_slot_w / 2, intake_z0, -eps])
                cube([intake_slot_w, intake_z1 - intake_z0, fp_t + 2 * eps]);
    }
}

module crow_window_cut(t) {
    x0 = bx(crow_win_x0); x1 = bx(crow_win_x1);
    z0 = crow_cz - crow_win_h / 2; z1 = crow_cz + crow_win_h / 2;
    c = crow_win_chamfer;
    hull() {
        translate([x0 - c, z0 - c, -eps]) cube([x1 - x0 + 2 * c, z1 - z0 + 2 * c, eps]);
        translate([x0, z0, c]) cube([x1 - x0, z1 - z0, eps]);
    }
    translate([x0, z0, c - eps]) cube([x1 - x0, z1 - z0, t - c + 3 * eps]);
}

// standoff at a hole [X, Z]: 8.5 mm round, trimmed flat on the screen side
// (|x'| < crow_boss_inner) so it clears the LCD module
module crow_boss(h, X) {
    xs = X - crow_cx;                 // board x' of this hole
    intersection() {
        cylinder(d = crow_boss_dia, h = h);
        translate([xs > 0 ? crow_boss_inner - xs : abs(xs) - crow_boss_inner - 2 * crow_boss_dia, -crow_boss_dia, -1])
            cube([2 * crow_boss_dia, 2 * crow_boss_dia, h + 2]);
    }
}
// pilot hole for a display screw, cut after the standoff is joined to the plate
module crow_pilot() {
    translate([0, 0, fp_t + crow_standoff_h - crow_pilot_depth]) cylinder(d = crow_pilot_dia, h = crow_pilot_depth + 2 * eps);
}

module front_panel_installed() {
    translate([0, box_d, 0]) rotate([90, 0, 0]) front_panel_print();
}

// Display fit coupon (NM-CYD-C5): the panel's display region 1:1 (same plate, window,
// chamfer, standoffs, pilot holes), printed the same way. Mount the board
// on it before printing the full front panel.
module display_test_coupon() {
    m = 6;
    u0 = bx(-crow_hole_w / 2) - crow_boss_dia / 2 - m;
    u1 = bx(crow_hole_w / 2) + crow_boss_dia / 2 + m;
    v0 = crow_cz - crow_hole_h / 2 - crow_boss_dia / 2 - m;
    v1 = crow_cz + crow_hole_h / 2 + crow_boss_dia / 2 + m;
    translate([-u0, -v0, 0]) difference() {
        union() {
            translate([u0, v0, 0]) cube([u1 - u0, v1 - v0, fp_t]);
            for (p = crow_holes_xz)
                translate([p[0], p[1], fp_t - eps]) crow_boss(crow_standoff_h + eps, p[0]);
        }
        crow_window_cut(fp_t);
        for (p = crow_holes_xz) translate([p[0], p[1], 0]) crow_pilot();
        // orientation mark: notch on the edge that faces the floor (speaker-jack edge; CN1/P1 go up)
        translate([(u0 + u1) / 2 - 3, v0 - eps, -eps]) cube([6, 2, fp_t + 2 * eps]);
    }
}

// ============================================================================
//  Lid — KP200 flush mount, DROK meter, outlet slots, heatsink hold-down.
//  Modelled outer face down (z = 0), plan coordinates as installed.
// ============================================================================
module lid_print_orientation() {
    kp_hole_skins(kp_center_x, kp_center_y);
    hs_holddown();
    lid_stiffeners();
    difference() {
        union() {
            cube([box_w, box_d, lid_t]);
            for (p = kp_screw_positions)
                translate([p[0], p[1], lid_t]) kp_lid_boss(kp_lid_boss_h);
            // Retaining bead along the front edge: sits in the front panel's top
            // chamfer and keeps the panel's top edge from bowing outward.
            b = fp_top_chamfer - fp_bead_gap;
            translate([0, box_d, lid_t - eps]) rotate([90, 0, 90])
                linear_extrude(box_w) polygon([[0, 0], [-b, 0], [0, b + eps]]);
        }

        for (p = boss_positions) {
            translate([p[0], p[1], -eps])
                cylinder(d = lid_screw_clear_dia, h = lid_t + 2 * eps);
            translate([p[0], p[1], -eps])
                cylinder(d1 = lid_screw_csk_dia, d2 = lid_screw_clear_dia, h = lid_screw_csk_depth + eps);
        }

        translate([kp_center_x - kp_window_x / 2, kp_center_y - kp_window_y / 2, -eps])
            cube([kp_window_x, kp_window_y, lid_t + kp_lid_boss_h + 2 * eps]);
        for (p = kp_screw_positions)
            translate([p[0], p[1], -eps])
                cylinder(d = kp_pilot_dia, h = lid_t + kp_lid_boss_h + 2 * eps);
        for (p = kp_screw_positions)
            translate([p[0], p[1], 0]) kp_tab_recess();
        for (dy = [-(kp_screw_spacing / 2 + kp_capscrew_offset), kp_screw_spacing / 2 + kp_capscrew_offset])
            translate([kp_center_x, kp_center_y + dy, -eps])
                cylinder(d = kp_capscrew_clear_dia, h = lid_t + kp_lid_boss_h + 2 * eps);

        // DROK AC meter, long side along X
        translate([drok_center_x - drok_cut_l / 2, drok_center_y - drok_cut_w / 2, -eps])
            cube([drok_cut_l, drok_cut_w, lid_t + 2 * eps]);
        if (drok_panel_t < lid_t)
            translate([drok_center_x - drok_cut_l / 2 - 3, drok_center_y - drok_cut_w / 2 - 6, drok_panel_t])
                cube([drok_cut_l + 6, drok_cut_w + 12, lid_t - drok_panel_t + eps]);

        vent_span = (vent_slot_count - 1) * vent_slot_gap;
        for (i = [0 : vent_slot_count - 1])
            translate([vent_center_x - vent_slot_len / 2,
                       vent_center_y - vent_span / 2 + i * vent_slot_gap - vent_slot_w / 2,
                       -eps])
                cube([vent_slot_len, vent_slot_w, lid_t + 2 * eps]);
    }
}

// Two ribs across the KP200's end of the lid, so pushing a plug in or pulling
// it out does not flex the lid between its screws. The rear one runs just in
// front of the two rear screw bosses; the front one drops into the top of the
// display pocket, between its rear wall and the back of the board.
lid_rib_rear_y  = cy_r + boss_outer_dia / 2 + 1.1;
lid_rib_front_y = (lv_y_top + crow_pcb_back_y - crow_back_depth) / 2 - lid_rib_t / 2;
module lid_stiffeners() {
    x0 = lid_corbels[2][0] + boss_outer_dia / 2 + 0.5;
    translate([x0, lid_rib_rear_y, lid_t - eps]) cube([dc_x_max - 0.5 - x0, lid_rib_t, lid_rib_h + eps]);
    translate([lv_x0 + 1, lid_rib_front_y, lid_t - eps]) cube([lv_w - 2, lid_rib_t, lid_rib_h + eps]);
}

// Heatsink hold-down: an L-shaped rib on the lid's inner face that stops
// hs_hold_gap above the heatsink, along its rear edge (over the SSR side) and
// its end beside the display pocket. The heatsink cannot climb out of its 5 mm fence if the
// box is tipped or carried. The same rib screens the meter terminals and the
// KP200 from anything pushed through the lid slots. Prints straight up.
module hs_holddown() {
    h = shell_h - heatsink_top_z - hs_hold_gap;
    t = hs_hold_t;
    y = hs_y0 + hs_hold_y;
    x0 = hs_x0 + 3;
    x1 = hs_x0 + hs_len_x - 0.6;
    translate([x0, y - t / 2, lid_t - eps]) cube([x1 - x0, t, h + eps]);
    translate([x1 - t, y - t / 2, lid_t - eps]) cube([t, hs_dep_y - hs_hold_y - 3 + t / 2, h + eps]);
    for (x = [x0 + 4, (x0 + x1) / 2 - 1])
        translate([x, y, lid_t - eps]) rotate([90, 0, 90]) linear_extrude(2) polygon([[0, 0], [-10, 0], [0, 16]]);
}

// ============================================================================
//  Test coupons and shared cut-outs (unchanged from v12.1: the printed coupons stay valid)
// ============================================================================
trim_plate_w = 58;
trim_plate_h = 48;
trim_plate_t = 1.5;

module iec_trim_plate() {
    cx = trim_plate_w / 2;
    cy = trim_plate_h / 2;
    difference() {
        cube([trim_plate_w, trim_plate_h, trim_plate_t]);
        translate([cx - inlet_cutout_w / 2, cy - inlet_cutout_h / 2, -eps])
            cube([inlet_cutout_w, inlet_cutout_h, trim_plate_t + 2 * eps]);
        for (dy = [-inlet_screw_spacing / 2, inlet_screw_spacing / 2])
            translate([cx, cy + dy, -eps])
                cylinder(d = inlet_screw_dia, h = trim_plate_t + 2 * eps);
    }
}

module iec_test_coupon() {
    coupon_w = inlet_face_w + 16;
    coupon_h = inlet_face_h + 16;
    coupon_t = wall_t;
    cx = coupon_w / 2;
    cy = coupon_h / 2;
    difference() {
        cube([coupon_w, coupon_h, coupon_t]);
        translate([cx, cy, 0]) rotate([90, 0, 0]) inlet_cut(coupon_t);
    }
}

module rounded_rect_2d(w, h, r) {
    offset(r = r) offset(delta = -r) square([w, h], center = true);
}
module kp_tab_recess() {
    hull() {
        translate([0, 0, -eps])
            linear_extrude(0.01)
                rounded_rect_2d(kp_ear_w + 2 * kp_ear_chamfer, kp_ear_h + 2 * kp_ear_chamfer, kp_ear_corner_r);
        translate([0, 0, kp_ear_recess - 0.01])
            linear_extrude(0.01)
                rounded_rect_2d(kp_ear_w, kp_ear_h, kp_ear_corner_r);
    }
}

// The lid prints outer face down, so the roof of each ear recess is a bridge
// kp_ear_recess above the bed. A one-layer skin closes the screw hole and the
// captive-screw hole at that roof: the first roof layer is then a plain bridge
// (no hole edges drawn in mid-air), and the skins are pierced at assembly.
// Print coordinates; (cx, cy) = KP200 centre.
module kp_hole_skins(cx, cy) {
    if (kp_hole_skin > 0)
        for (s = [-1, 1]) {
            translate([cx, cy + s * kp_screw_spacing / 2, kp_ear_recess])
                cylinder(d = kp_pilot_dia + 0.4, h = kp_hole_skin);
            translate([cx, cy + s * (kp_screw_spacing / 2 + kp_capscrew_offset), kp_ear_recess])
                cylinder(d = kp_capscrew_clear_dia + 0.4, h = kp_hole_skin);
        }
}

// v13.2: pilot-hole coupon. Five 8 mm bosses, 10 mm tall on a 3 mm plate, with
// 10 mm deep pilot holes of 2.5 / 2.6 / 2.7 / 2.8 / 2.9 mm (1-5 dimples), the
// same as the lid-screw bosses. Drive an M3 screw into each: the right size
// threads in firmly by hand with a screwdriver, holds when you pull, and does
// not split or bulge the boss. The model uses 2.7 (M3) and 2.8 (KP200).
pilot_coupon_dias = [2.5, 2.6, 2.7, 2.8, 2.9];
module pilot_hole_coupon() {
    pitch = 14;
    n = len(pilot_coupon_dias);
    difference() {
        union() {
            cube([n * pitch, 20, 3]);
            for (i = [0 : n - 1]) translate([pitch / 2 + i * pitch, 12, 3 - eps]) cylinder(d = boss_outer_dia, h = 10 + eps);
        }
        for (i = [0 : n - 1]) {
            translate([pitch / 2 + i * pitch, 12, 3]) cylinder(d = pilot_coupon_dias[i], h = 10 + eps);
            for (k = [0 : i]) translate([pitch / 2 + i * pitch - 5 + k * 2.5, 3, 3 - 0.8]) cylinder(d = 1.6, h = 1, $fn = 16);
        }
    }
}

module kp200_test_coupon() {
    coupon_w = kp_wid_x + 20;
    coupon_h = kp_len_y + 20;
    coupon_t = lid_t;
    cx = coupon_w / 2;
    cy = coupon_h / 2;
    kp_hole_skins(cx, cy);
    difference() {
        union() {
            cube([coupon_w, coupon_h, coupon_t]);
            for (dy = [-kp_screw_spacing / 2, kp_screw_spacing / 2])
                translate([cx, cy + dy, coupon_t]) kp_lid_boss(kp_lid_boss_h);
        }
        translate([cx - kp_window_x / 2, cy - kp_window_y / 2, -eps])
            cube([kp_window_x, kp_window_y, coupon_t + kp_lid_boss_h + 2 * eps]);
        for (dy = [-kp_screw_spacing / 2, kp_screw_spacing / 2])
            translate([cx, cy + dy, -eps])
                cylinder(d = kp_pilot_dia, h = coupon_t + kp_lid_boss_h + 2 * eps);
        for (dy = [-kp_screw_spacing / 2, kp_screw_spacing / 2])
            translate([cx, cy + dy, 0]) kp_tab_recess();
        for (dy = [-(kp_screw_spacing / 2 + kp_capscrew_offset), kp_screw_spacing / 2 + kp_capscrew_offset])
            translate([cx, cy + dy, -eps])
                cylinder(d = kp_capscrew_clear_dia, h = coupon_t + kp_lid_boss_h + 2 * eps);
    }
}

// NEMA 5-15R snap-in socket cutout + inside pocket thinning the wall to
// os_panel_t (45-degree top, no ceiling to bridge).
module oven_socket_cut() {
    translate([-eps, os_center_y - os_cut / 2, os_center_z - os_cut / 2])
        cube([wall_t + 2 * eps, os_cut, os_cut]);
    if (os_panel_t < wall_t) {
        d  = wall_t - os_panel_t;
        ps = os_face + 2 * os_pocket_margin;
        zb = os_center_z - ps / 2;
        zt = os_center_z + ps / 2;
        hull() {
            translate([os_panel_t, os_center_y - ps / 2, zb])
                cube([d + eps, ps, zt - zb - d]);
            translate([wall_t, os_center_y - ps / 2, zb])
                cube([eps, ps, zt - zb]);
        }
    }
}

// FILSHU inlet cutout + side clip reliefs cut from the inside (45-degree tops).
// Origin = cutout centre on the OUTER face; wall from y=0 (outside) to y=t.
module inlet_cut(t) {
    translate([-inlet_cutout_w / 2, -eps, -inlet_cutout_h / 2])
        cube([inlet_cutout_w, t + 2 * eps, inlet_cutout_h]);
    if (inlet_clip_panel_t < t) {
        d  = t - inlet_clip_panel_t;
        hz = inlet_cutout_h / 2 + inlet_clip_relief_extra_h;
        for (s = [-1, 1])
            hull() {
                translate([s > 0 ? inlet_cutout_w / 2 - eps : -inlet_cutout_w / 2 - inlet_clip_relief_w,
                           inlet_clip_panel_t, -hz])
                    cube([inlet_clip_relief_w + eps, d + eps, 2 * hz - d]);
                translate([s > 0 ? inlet_cutout_w / 2 - eps : -inlet_cutout_w / 2 - inlet_clip_relief_w,
                           t, -hz])
                    cube([inlet_clip_relief_w + eps, eps, 2 * hz]);
            }
    }
}

// Heatsink locator fence. The socket-side strip is solid to the wall; the other strip
// is solid to the pocket's side wall.
module heatsink_fence() {
    xl0 = wall_t - eps;
    xl1 = hs_x0 - hs_clear;
    xr0 = hs_x0 + hs_len_x + hs_clear;
    xr1 = lv_x0 - lv_wall_t + eps;
    yl = hs_y0 - hs_clear - fence_t;
    yh = hs_y0 + hs_dep_y + hs_clear;
    translate([xl0, yl, floor_t - eps]) cube([xl1 - xl0, yh + fence_t - yl, fence_h + eps]);
    translate([xr0, yl, floor_t - eps]) cube([xr1 - xr0, yh + fence_t - yl, fence_h + eps]);
    for (y = [yl, yh]) {
        translate([xl0, y, floor_t - eps]) cube([xl1 - xl0 + fence_stub, fence_t, fence_h + eps]);
        translate([xr0 - fence_stub, y, floor_t - eps]) cube([xr1 - xr0 + fence_stub, fence_t, fence_h + eps]);
    }
}

// Shelly pocket against the USB wall: two ribs and a low lip.
module shelly_pocket() {
    iw = shelly_w + 2 * shelly_clear;
    it = shelly_t + 2 * shelly_clear;
    for (y = [shelly_y0 - shelly_rib_t, shelly_y0 + iw])
        translate([dc_x_max - it - shelly_rib_t, y, floor_t - eps])
            cube([it + shelly_rib_t + eps, shelly_rib_t, shelly_rib_h + eps]);
    translate([dc_x_max - it - shelly_rib_t, shelly_y0 - shelly_rib_t, floor_t - eps])
        cube([shelly_rib_t, iw + 2 * shelly_rib_t, shelly_lip_h + eps]);
}

os_coupon_cuts   = [24.5, 24.75, 25.0];
os_coupon_panels = [os_panel_t - 0.5, os_panel_t, os_panel_t + 0.5];
module oven_socket_coupon() {
    cell = os_face + 2 * os_pocket_margin + 5;
    ps   = os_face + 2 * os_pocket_margin;
    difference() {
        cube([3 * cell, 3 * cell, wall_t]);
        for (r = [0 : 2]) for (c = [0 : 2]) {
            cx = c * cell + cell / 2;
            cy = r * cell + cell / 2;
            cut = os_coupon_cuts[r];
            pt  = min(os_coupon_panels[c], wall_t);
            translate([cx - cut / 2, cy - cut / 2, -eps]) cube([cut, cut, wall_t + 2 * eps]);
            if (pt < wall_t)
                translate([cx - ps / 2, cy - ps / 2, pt]) cube([ps, ps, wall_t - pt + eps]);
            for (k = [0 : r]) translate([c * cell + 1.2, cy - 4 + k * 3, wall_t - 0.8]) cylinder(d = 1.6, h = 1, $fn = 16);
            for (k = [0 : c]) translate([cx - 4 + k * 3, r * cell + cell - 1.2, wall_t - 0.8]) cylinder(d = 1.6, h = 1, $fn = 16);
        }
    }
}

// v12.1: DROK meter cutout coupon. Columns: cutout size (small, nominal,
// large; dimples along the bottom edge count 1-3). Rows: panel thickness 2.0
// (front row, 1 dimple on the left edge) and 3.0 (back row, 2 dimples).
drok_coupon_cuts   = [[45.2, 73.6], [45.6, 74.0], [46.0, 74.4]];
drok_coupon_panels = [2.0, 3.0];
module drok_meter_coupon() {
    cw = drok_face_w + 8;
    cl = drok_face_l + 8;
    difference() {
        cube([3 * cw, 2 * cl, 3]);
        for (r = [0 : 1]) for (c = [0 : 2]) {
            cx = c * cw + cw / 2;
            cy = r * cl + cl / 2;
            cut = drok_coupon_cuts[c];
            pt = drok_coupon_panels[r];
            translate([cx - cut[0] / 2, cy - cut[1] / 2, -eps]) cube([cut[0], cut[1], 3 + 2 * eps]);
            if (pt < 3)   // z 0 = meter face side (print face-down, like the lid); clip side thinned
                translate([cx - cut[0] / 2 - 2.5, cy - cut[1] / 2 - 2, pt]) cube([cut[0] + 5, cut[1] + 4, 3 - pt + eps]);
            for (k = [0 : c]) translate([cx - 4 + k * 4, r * cl + 1.6, 3 - 0.8]) cylinder(d = 1.6, h = 1, $fn = 16);
            for (k = [0 : r]) translate([c * cw + 1.6, cy - 2 + k * 4, 3 - 0.8]) cylinder(d = 1.6, h = 1, $fn = 16);
        }
    }
}

// ============================================================================
//  Component keepouts [name, [x0,y0,z0], [x1,y1,z1]] — echoed for the
//  verification script, drawn by component_previews().
// ============================================================================
crow_y_back = crow_pcb_back_y - crow_back_depth;
crow_win_a = [144, 162, 22.4, 33.2];   // [x0, x1, z0, z1]
keepouts = [
    ["heatsink", [hs_x0, hs_y0, floor_t], [hs_x0 + hs_len_x, hs_y0 + hs_dep_y, floor_t + hs_h]],
    ["ssr", [ssr_x0, ssr_y0, ssr_z0], [ssr_x0 + ssr_len_x, hs_y0, ssr_z0 + ssr_h_z]],
    ["ssr_wiring_zone", [ssr_x0, ssr_y0 - ssr_wire_zone, ssr_z0], [ssr_x0 + ssr_len_x, ssr_y0, ssr_z0 + ssr_h_z]],
    // straight wires out of the SSR ends (bare wire under saddle clamps)
    ["ssr_ac_wire_channel", [wall_t, ssr_wire_band[0], ssr_z0], [ssr_x0, ssr_wire_band[1], ssr_z0 + ssr_h_z]],
    ["ssr_dc_wire_zone", [ssr_x0 + ssr_len_x, ssr_wire_band[0], ssr_z0],
                         [lv_x0 - lv_wall_t, hs_y0 - hs_clear - fence_t - 0.5, ssr_z0 + ssr_h_z]],
    ["inlet", [inlet_center_x - inlet_cutout_w / 2, wall_t, inlet_center_z - inlet_cutout_h / 2],
              [inlet_center_x + inlet_cutout_w / 2, wall_t + inlet_body_depth + inlet_wire_clearance_depth, inlet_center_z + inlet_cutout_h / 2]],
    ["oven_socket", [os_panel_t, os_center_y - os_face / 2, os_center_z - os_face / 2],
                    [os_depth, os_center_y + os_face / 2, os_center_z + os_face / 2]],
    ["shelly", [dc_x_max - shelly_clear - shelly_t, shelly_y0 + shelly_clear, floor_t],
               [dc_x_max - shelly_clear, shelly_y0 + shelly_clear + shelly_w, floor_t + shelly_h]],
    // v13.4: 5 V module on its cradle, and its pins and sleeved leads in front of it
    ["psu_5v", [psu_x0, psu_y0, psu_z0], [psu_x0 + psu_l, psu_y1, psu_z1]],
    // (v13.5: at the module's two ends; the clamp's front tongue stands between them)
    ["psu_5v_leads_dc", [psu_x0, psu_y0 - psu_pin_zone, psu_z0], [psu_x0 + 12, psu_y0, psu_z1]],
    ["psu_5v_leads_ac", [psu_x0 + psu_l - 12, psu_y0 - psu_pin_zone, psu_z0], [psu_x0 + psu_l, psu_y0, psu_z1]],
    ["kp200_body", [kp_center_x - kp_body_x / 2, kp_center_y - kp_body_y / 2, kp_bottom_z],
                   [kp_center_x + kp_body_x / 2, kp_center_y + kp_body_y / 2, shell_h]],
    // v13.6: Wagos on their back edges in the corner rack, and the space above their wire entries
    for (k = [0 : 2]) let (x = wr_x0 + wr_wall + 0.2 + k * (wr_bay_t + wr_shelf))
        [str("wago_415_", k + 1), [x, wr_y0 + wr_wall + 0.3, wr_z0 + 0.05], [x + 8.4, wr_y0 + wr_wall + 30.3, wr_z0 + 18.65]],
    ["wago_413", [wr_x3 + 0.3, wr_y1 + 0.2, wr_z0 + 0.05], [wr_x3 + 19.1, wr_y1 + 8.6, wr_z0 + 18.65]],
    ["wago_wires", [wr_x0, wr_y0, wr_top + 0.1], [171, 31, wr_top + 25]],
    // v13.6: the meter's CT (body with its window left open, hinge and latch) and the oven wire through it
    ["ct_lower", [ct_x0 + 0.02, ct_yc - ct_w / 2, ct_z0 + 0.02], [ct_x0 + ct_dep - 0.02, ct_yc + ct_w / 2, ct_bar_z - 0.02]],
    ["ct_side_r", [ct_x0 + 0.02, ct_yc - ct_w / 2, ct_bar_z], [ct_x0 + ct_dep - 0.02, ct_yc - ct_win / 2, ct_bar_z + ct_win]],
    ["ct_side_f", [ct_x0 + 0.02, ct_yc + ct_win / 2, ct_bar_z], [ct_x0 + ct_dep - 0.02, ct_yc + ct_w / 2, ct_bar_z + ct_win]],
    ["ct_cap", [ct_x0 + 0.02, ct_yc - ct_w / 2, ct_bar_z + ct_win + 0.02], [ct_x0 + ct_dep - 0.02, ct_yc + ct_w / 2, ct_z0 + ct_h]],
    ["ct_ear_r", [ct_x0 + 3, wall_t + 0.2, ct_z0 + 16], [ct_x0 + ct_dep - 3, ct_yc - ct_w / 2, ct_z0 + 34]],
    ["ct_ear_f", [ct_x0 + 3, ct_yc + ct_w / 2, ct_z0 + 16], [ct_x0 + ct_dep - 3, jz_y1, ct_z0 + 34]],
    ["ct_wire", [jz_x0, ct_yc - 4, ct_bar_z + ct_bar_h + 0.1], [94, ct_yc + 4, ct_bar_z + ct_win - 0.1]],
    // Display board (NM-CYD-C5) — LCM, PCB + back-side parts, cable plugs above, speaker plug below, USB-C plug
    ["crow_lcm", [bx(crow_lcm_x0), crow_pcb_front_y, crow_cz - crow_lcm_h / 2],
                 [bx(crow_lcm_x1), crow_pcb_front_y + crow_lcm_t, crow_cz + crow_lcm_h / 2]],
    // PCB + back-side parts. v13.5: the 5.55 mm depth allowance is for the tallest parts; in the
    // window where the MAX6675 adapter's strap stands the STEP's tallest part reaches back to Y 129.79
    // (a button), and below that window to Y 126.65 (the speaker jack).
    ["crow_pcb", [bx(-crow_pcb_w / 2), crow_y_back, bz(crow_pcb_h / 2)], [crow_win_a[0], crow_pcb_front_y, bz(-crow_pcb_h / 2)]],
    ["crow_pcb_2", [crow_win_a[1], crow_y_back, bz(crow_pcb_h / 2)], [bx(crow_pcb_w / 2), crow_pcb_front_y, bz(-crow_pcb_h / 2)]],
    ["crow_pcb_3", [crow_win_a[0], 126.6, bz(crow_pcb_h / 2)], [crow_win_a[1], crow_pcb_front_y, crow_win_a[2]]],
    ["crow_pcb_4", [crow_win_a[0], crow_y_back, crow_win_a[3]], [crow_win_a[1], crow_pcb_front_y, bz(-crow_pcb_h / 2)]],
    ["crow_pcb_window", [crow_win_a[0], 129.5, crow_win_a[2]], [crow_win_a[1], crow_pcb_front_y, crow_win_a[3]]],
    // v13.3: plugs and cables leave the board's top edge
    ["crow_cable_zone", [bx(crow_conn_x0) - 1, crow_y_back, bz(-crow_pcb_h / 2)],
                        [bx(crow_conn_x1) + 1, crow_pcb_front_y, bz(-crow_pcb_h / 2) + crow_cable_zone]],
    ["crow_spk_plug", [bx(crow_spk_x0) - 1, crow_y_back, bz(crow_pcb_h / 2) - 7],
                      [bx(crow_spk_x1) + 1, crow_pcb_back_y, bz(crow_pcb_h / 2)]],
    ["usb_plug", [bx(crow_pcb_w / 2), crow_usb_cy - usb_plug_t / 2, crow_usb_cz - usb_plug_w / 2],
                 [box_w + 25, crow_usb_cy + usb_plug_t / 2, crow_usb_cz + usb_plug_w / 2]],
    // v13.5: MAX6675 board upright on its adapter, terminal block, plugs on its bent header, thermocouple fork lugs
    ["max6675", [ma_end_x - ma_brd_l, ma_ped_y + 0.02, ma_hole_z - ma_brd_w / 2], [ma_end_x, ma_ped_y + ma_brd_t + 2.5, ma_hole_z + ma_brd_w / 2]],
    ["max6675_terminals", [ma_end_x - 11.5, ma_ped_y + ma_brd_t + 2.5, ma_hole_z - ma_brd_w / 2], [ma_end_x, ma_ped_y + ma_brd_h, ma_hole_z + ma_brd_w / 2]],
    ["max6675_plugs", [ma_end_x - ma_brd_l - 27, ma_ped_y, ma_hole_z - 6.6], [ma_end_x - ma_brd_l - 0.6, ma_ped_y + 9, ma_hole_z + 6.6]],
    ["max6675_lugs", [ma_end_x + 1.4, ma_ped_y + ma_brd_t, ma_hole_z - 7.5], [dc_x_max - 1, ma_ped_y + ma_brd_h, ma_hole_z + 7.5]],
    // DROK meter body under the lid, and its terminal/wire zone below it
    ["drok_meter", [drok_center_x - drok_body_l / 2, drok_center_y - drok_body_w / 2, shell_h - drok_body_d],
                   [drok_center_x + drok_body_l / 2, drok_center_y + drok_body_w / 2, shell_h]],
    // KWS-AC301 photos: one green block recessed in the short end left of the text (+X here), wires leave sideways
    ["drok_terminals", [drok_center_x + drok_body_l / 2, drok_center_y - drok_body_w / 2, shell_h - drok_body_d - drok_wire_zone],
                       [drok_center_x + drok_body_l / 2 + 12, drok_center_y + drok_body_w / 2, shell_h]]
];
for (k = keepouts) echo(str("KO|", k[0], "|", k[1][0], "|", k[1][1], "|", k[1][2], "|", k[2][0], "|", k[2][1], "|", k[2][2]));

module component_keepouts() {
    for (k = keepouts) translate(k[1]) cube(k[2] - k[1]);
}

// ============================================================================
//  Small helpers
// ============================================================================
module kp_lid_boss(h = 7) {
    cylinder(d = kp_lid_boss_dia, h = h);   // the pilot hole is cut through it with the lid's holes
}


// ============================================================================
//  Composite views
// ============================================================================
module lid_printable() {
    // v9.3: emitted MIRRORED for printing; flipping the printed part toward
    // you (about X) at assembly restores true plan coordinates.
    translate([0, box_d, 0]) mirror([0, 1, 0]) lid_print_orientation();
}

module lid_assembly_orientation() {
    translate([0, box_d, box_h]) rotate([180, 0, 0]) lid_printable();
}

module component_previews() {
    if (show_components) {
        color("DimGray", component_alpha) component_keepouts();
        color("Purple", component_alpha)
            translate([kp_center_x - kp_wid_x / 2, kp_center_y - kp_len_y / 2, box_h + 0.2])
                cube([kp_wid_x, kp_len_y, 1.5]);
        color("Firebrick", component_alpha)
            translate([drok_center_x - drok_face_l / 2, drok_center_y - drok_face_w / 2, box_h + 0.2])
                cube([drok_face_l, drok_face_w, 1.5]);
    }
}

module assembly_view() {
    color("SteelBlue") bottom_shell();
    color("LightGray", 0.85) lid_assembly_orientation();
    color("DarkSlateGray") front_panel_installed();
    component_previews();
}
