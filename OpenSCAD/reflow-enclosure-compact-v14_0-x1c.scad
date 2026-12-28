// ============================================================================
//  DIY Reflow Oven Controller — Compact Bench Enclosure (v14.0, X1C)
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
//  v13.7 (2026-12, never merged or printed): the v13.5/v13.6 add-ons reworked to
//  fit the v13.4 bottom without drilling. Fourteen parts; rejected as too complicated.
//  v14.0 (2026-12): one new bottom with the mounts printed into it. It takes the
//  printed v13.2 lid and v13.3 front panel unchanged. Six small clamps and nine
//  screws hold everything:
//  - heatsink_bar: over the heatsink's front edge, on ledges of the front posts
//  - side_clamp: the 5 V module and the Shelly. The Shelly now stands with its
//    terminals facing the rear, toward the Wagos.
//  - wago_bar: four Wagos on end in open-topped bays, entries to the USB wall
//  - ct_jaw + ct_bar: the meter's CT, 25-42 mm deep
//  - lead_clamp: the probe's lead
//  The MAX6675 board screws straight onto a pedestal on the pocket's rear wall.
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

/* [Mains side: Shelly 1PM Gen4, USB wall] -- v14.0
   Case 37 x 42 x 16, terminals along one 42 mm edge. It stands on a 37 mm edge
   with the terminals facing the rear, straight at the Wagos' wire channel, so
   its top edge is plain case and one clamp can hold it. */
shelly_l = 37; shelly_h = 42; shelly_t = 16;     // along Y, up, across
shelly_clear = 0.6;
shelly_front_gap = 0.5;     // case to the pocket wall in front of it
shelly_stop_h = 2.8;        // rear stop: rests on the 3.1 mm solid corner below the terminals
shelly_wall_t = 2;

/* [Mains side: junction zone (the meter's CT), floor] */
jz_x0 = 36;                 // past the oven socket body
jz_y1 = ssr_y0 - ssr_wire_zone;   // = 40.1; the SSR's terminal zone starts here
jz_h  = 37;
tie_h = 5;                  // wire anchor: a 5 x 3 mm tunnel under a 2 mm bar

/* [Mains side: 5 V supply for the display, floor under the KP200]
   Mean Well IRM-05-5, 45.7 (L) x 25.4 (W) x 21.5 (H) mm, pins on an L x W
   face. Stands on an L x H side: footprint L (X) x H (Y), W tall, pin face
   toward the rear wall (-Y), back against the pocket wall. AC end toward the
   Shelly (+X), DC end toward the control slot (-X). */
psu_l = 45.7; psu_w = 25.4; psu_h = 21.5;
psu_clear = 0.6;            // Mean Well gives no tolerance: room for +/- 0.5 each way
psu_x0 = 108;
psu_back_gap = 0.3;
psu_stop_t = 2;
psu_stop_h = 12;            // stops, from the floor
psu_pin_zone = 18;          // pins + soldered, sleeved leads in front of the pin face

/* [Built-in mounts] -- v14.0
   Everything is printed into the bottom except six small clamps. All screws are
   M3 into 2.7 mm pilots, driven from above (lid off) or the front (panel off). */
add_pilot = 2.7;
// heatsink bar: two ledges grow sideways out of the front posts above the intake slots
hb_ledge = 10; hb_t = 3.6; hb_reach = 8; hb_gap = 0.5;
// clamp for the 5 V module and the Shelly
pc_t = 3.6; pc_y0 = 86; pc_xa = 116; pc_sx = 157.9; pc_sy = 95; pc_wall = 2.6; pc_reach = 9;
// Wago bays: each connector stands on its end, wire entries toward the USB wall
wb_x0 = 146; wb_y0 = 3.3; wb_t = 9; wb_wall = 1.4; wb_d = 19.2; wb_lip = 1; wb_lip_t = 1.2;
wb_l5 = 30; wb_l3 = 18.7;   // 221-415 and 221-413, along the row of entries
wb_bar_x0 = 156; wb_bar_w = 9; wb_bar_t = 3.6; wb_sy = 49.4;
// CT mount. GL-KH16AL split-core CT sold with the KWS-AC301 / DROK meter.
// From the meter's published drawings: body 30 wide, 46.5 tall, window 15, 36.5
// over the hinge and latch. Depth along the wire: 31 or 40.6, the drawings
// disagree, hence the sliding jaw.
ct_w = 30; ct_h = 46.5; ct_dep = 31; ct_dep_min = 25; ct_dep_max = 42;
ct_win = 15.2; ct_win_z = 20.8;     // window, and its lowest point above the CT's base (scaled from the drawing)
ct_yc = 21;
ct_x0 = 44.5;               // fixed post's face
ct_z0 = 8.3;                // top of the plinth
ct_post_top = 25.5;         // with M3 x 16 the bar clamps windows that start 17.4 to 24 above the base
ct_bar_w = 10; ct_bar_h = 5; ct_bar_r = 7;
ct_bar_z = ct_z0 + ct_win_z;
ct_jaw_l = 8.5; ct_jaw_s = 4.2;     // jaw length; its face to its screws
ct_foot_y = 31.8; ct_foot_h = 5;    // jaw's floor screw, and its foot
ct_slot_w = 2.4;            // the screw cuts its thread into both sides of a slot

/* [Low-voltage pocket: MAX6675 board] -- v14.0
   Upright on a pedestal on the pocket's rear wall, parts facing the front panel.
   Board (GODIYMODULES "V328", from the product photo, rectified and scaled by
   its 2.54 mm header): 15 wide, about 32 long, one 3.2 hole on the centreline
   17.5 from the terminal end. The screw cuts into a slot, so the hole may sit
   ma_adj either side of that; the shelf under the board stops it turning. */
ma_brd_l = 32; ma_brd_w = 15; ma_brd_t = 1.6;
ma_brd_h = 13;              // board + terminal block
ma_hole_from_end = 17.5;    // hole to the terminal end
ma_end_x = 160;             // terminal end: 21 mm to the USB wall for the fork lugs
ma_hole_z = 40.9;
ma_ped = 5.4;               // pedestal, from the wall to the board's back face
ma_shelf = 8.1;             // shelf below the hole's axis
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
    [cx_r, 50, 1, 0]                         // USB wall, behind the Shelly (fixed by the printed lid)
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

// Wire anchor for the SSR control and 5 V wires, beside the control slot
tie_anchors = [[lv_x0 + 8, 84, 90]];
tc_anchor_x = dc_x_max - 5;

// 5 V module and Shelly placement
psu_y1 = lv_ac_y_low - psu_back_gap;          // back face (pocket-wall side)
psu_y0 = psu_y1 - psu_h;                      // pin face
psu_z0 = floor_t;
psu_z1 = psu_z0 + psu_w;
shelly_y1 = lv_ac_y_low - shelly_front_gap;
shelly_y0 = shelly_y1 - shelly_l;             // terminal face
shelly_x1 = dc_x_max - shelly_clear;
shelly_x0 = shelly_x1 - shelly_t;
sw_x1 = shelly_x0 - shelly_clear;             // wall between the 5 V module and the Shelly
pc_z0 = psu_z1 + 0.6;                         // clamp underside
wb_top = floor_t + wb_l5;                     // tops of all four Wagos
wb_x1 = wb_x0 + wb_d;
function wb_y(k) = wb_y0 + k * (wb_t + wb_wall);
ma_hole_x = ma_end_x - ma_hole_from_end;
ma_ped_y = lv_y_low + ma_ped;                 // the board's back face

vent_rear_edge = vent_center_y - (vent_slot_count - 1) * vent_slot_gap / 2 - vent_slot_w / 2;

echo("=== Compact bench enclosure v14.0 / X1C / NM-CYD-C5 2.8 front panel + KP200 and DROK meter in the lid + FILSHU inlet + 5-15R socket ===");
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
assert(ma_ped_y + ma_brd_h <= crow_pcb_back_y - crow_back_depth, "MAX6675 terminal block reaches the back of the display");
assert(ma_hole_z + 9 <= lv_step_z0 - lv_slope_drop - 1, "MAX6675 board hits the sloped wall");
assert(dc_x_max - ma_end_x >= 20, "no room for the thermocouple's fork lugs");
assert(ctrl_slot_z1 + ctrl_slot_w / 2 <= lv_step_z0 - lv_slope_drop - 3, "control slot runs into the sloped wall");
assert(pc_z0 + pc_t + 1 <= kp_bottom_z, "5 V clamp hits the KP200 body");
assert(psu_x0 + psu_l + psu_clear <= pc_sx - 3.3, "clamp screw too close to the 5 V module");
assert(psu_y0 - psu_pin_zone >= wall_t + inlet_body_depth + inlet_wire_clearance_depth, "5 V module leads reach the inlet zone");
// --- KP200 against the pocket walls and the lid edge
assert(kp_front_reach + 1 <= lv_ac_y_top, "KP200 front captive screw hits the pocket's upper wall");
assert(kp_center_y + kp_body_y / 2 + 2 <= lv_ac_y_low, "KP200 body hits the pocket's lower wall");
assert(kp_center_x - kp_body_x / 2 >= lv_x0 + 12, "no wiring channel left between the heatsink column and the KP200 body");
assert(kp_center_x + kp_wid_x / 2 <= cx_r - lid_screw_csk_dia / 2 - 1,
       "a USB-wall lid screw would be under the KP200 faceplate");
assert(norm([max(0, kp_center_x - kp_wid_x / 2 - lid_post_sx[1]), max(0, lid_post_y - (kp_center_y + kp_len_y / 2))]) >= lid_screw_csk_dia / 2 + 0.4,
       "the middle-post lid screw would be under the KP200 faceplate corner");
assert(kp_center_x - kp_wid_x / 2 >= lid_corbels[2][0] + lid_screw_csk_dia / 2 + 0.5, "the rear-middle lid screw would be under the KP200 faceplate");
assert(lid_corbels[4][1] + boss_outer_dia / 2 + 8 <= shelly_y0, "no wire room behind the Shelly's terminals");
assert(lid_post_sx[1] - boss_pilot_dia / 2 - fp_post_ac[1][0] >= 2.2, "middle post: lid screw hole too close to the post's edge");
assert(shell_h - 15 + fp_pilot_dia / 2 + 3 <= shell_h - 0.2 - boss_pilot_depth, "front post: panel-screw hole runs into the lid-screw hole");
assert(kp_center_y - kp_len_y / 2 >= 2 && kp_center_y + kp_len_y / 2 <= fp_in, "KP200 faceplate overhangs the lid");
assert(kp_bottom_z >= inlet_center_z + inlet_cutout_h / 2 + 2, "KP200 body sits on the inlet's wiring");
// --- inlet, socket, Shelly
assert(inlet_center_z - inlet_cutout_h / 2 - inlet_clip_relief_extra_h >= floor_t + 0.2, "inlet clip relief cuts into the floor");
assert(inlet_center_x - inlet_face_w / 2 >= jz_x0 + 55, "junction zone narrower than 55 mm");
assert(wb_x0 - wb_wall >= inlet_center_x + inlet_cutout_w / 2 + 0.5, "Wago bays hit the inlet");
assert(os_center_y + os_face / 2 + os_pocket_margin <= ssr_wire_band[0] - 2, "oven socket pocket runs into the SSR's AC wire band");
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
else if (part == "heatsink_bar") translate([0, 0, -heatsink_top_z]) heatsink_bar();
else if (part == "side_clamp") translate([-pc_xa, 0, lv_ac_y_low - 0.3]) rotate([-90, 0, 0]) side_clamp();
else if (part == "wago_bar") translate([-wb_bar_x0, 0, -wb_top]) wago_bar();
else if (part == "ct_jaw") translate([-ct_x0 - ct_dep, 0, -ct_z0]) ct_jaw();
else if (part == "ct_bar") translate([-ct_bx0, 0, ct_bar_z + ct_bar_h]) rotate([180, 0, 0]) ct_bar();
else if (part == "lead_clamp") translate([0, 0, tl_x1]) rotate([0, 90, 0]) lead_clamp();
else if (part == "retainers") retainers();   // the six clamps, installed (used by verify_enclosure.py)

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
            heatsink_ledges();
            side_cradle();
            wago_bays();
            ct_seat();
            max_pedestal();
            lead_clamp_base();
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

        mount_cuts();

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

// Wire anchor: a 5 x 3 mm tunnel under a 2 mm bar.
module tie_anchor() {
    translate([-4.5, -2.5, 0]) difference() {
        cube([9, 5, tie_h + eps]);
        translate([2, -eps, -eps]) cube([5, 5 + 2 * eps, tie_h - 2 + 2 * eps]);
    }
}

// ============================================================================
//  Built-in mounts and their six clamps (v14.0), installed coordinates
// ============================================================================
// M3 countersunk clearance hole through a plate of thickness t, head at the top
module csk_hole(t) {
    translate([0, 0, -eps]) cylinder(d = 3.4, h = t + 2 * eps);
    translate([0, 0, t - 1.7]) cylinder(d1 = 3.4, d2 = 6.6, h = 1.7 + eps);
}

// --- Heatsink: a bar over its front edge, screwed to two ledges on the front posts
hb_xl = fp_post_ac[0][0] + fp_post_ac[0][1];     // inner faces of the two posts
hb_xr = fp_post_ac[1][0];
hb_sx = [hb_xl + hb_ledge / 2, hb_xr - hb_ledge / 2];
hb_sy = post_ac_y0 + post_ac_d / 2;
hb_top = heatsink_top_z - hb_gap;                // the bar meets the heatsink first
module heatsink_ledges() {
    zb = hb_top - 11;
    translate([0, fp_in, 0]) rotate([90, 0, 0]) linear_extrude(post_ac_d) {
        polygon([[hb_xl - 1, zb - hb_ledge - 1], [hb_xl + hb_ledge, zb], [hb_xl + hb_ledge, hb_top], [hb_xl - 1, hb_top]]);
        polygon([[hb_xr + 1, zb - hb_ledge - 1], [hb_xr - hb_ledge, zb], [hb_xr - hb_ledge, hb_top], [hb_xr + 1, hb_top]]);
    }
}
module heatsink_bar() {
    y0 = hs_y0 + hs_dep_y - hb_reach;
    difference() {
        translate([hb_xl + 0.3, y0, heatsink_top_z]) cube([hb_xr - hb_xl - 0.6, fp_in - 0.4 - y0, hb_t]);
        for (x = hb_sx) translate([x, hb_sy, heatsink_top_z]) csk_hole(hb_t);
    }
}

// --- 5 V module and Shelly: stops on the floor, one block between them, one clamp
module side_cradle() {
    xb = psu_x0 + psu_l + psu_clear;
    // block between the two: end stop for the module, side wall for the Shelly, screw post
    translate([xb, 87, floor_t - eps]) cube([sw_x1 - xb, lv_ac_y_low + eps - 87, pc_z0 - 0.2 - floor_t + eps]);
    translate([sw_x1 - shelly_wall_t, shelly_y0 + 14, floor_t - eps]) cube([shelly_wall_t, lv_ac_y_low + eps - shelly_y0 - 14, pc_z0 - 0.2 - floor_t + eps]);
    // Shelly: rear stop under its terminals
    translate([sw_x1 - shelly_wall_t, shelly_y0 - 0.5 - 3, floor_t - eps]) cube([dc_x_max + eps - sw_x1 + shelly_wall_t, 3, shelly_stop_h + eps]);
    // module: stop at the DC end, and one between its pin groups
    translate([psu_x0 - psu_clear - psu_stop_t, psu_y0 + 3, floor_t - eps]) cube([psu_stop_t, lv_ac_y_low + eps - psu_y0 - 3, psu_stop_h + eps]);
    translate([psu_x0 + psu_l / 2 - 7, psu_y0 - 0.4 - 2.4, floor_t - eps]) cube([14, 2.4, psu_stop_h + eps]);
}
// Reaches past the module's middle, so neither end can lift; its long edge runs
// along the pocket wall, so one screw is enough. Same outline all the way
// through: prints standing on that edge.
module side_clamp() {
    zs = floor_t + shelly_h + 0.6;               // case is +/- 0.5
    y1 = lv_ac_y_low - 0.3;
    difference() {
        translate([0, y1, 0]) rotate([90, 0, 0]) linear_extrude(y1 - pc_y0)
            polygon([[pc_xa, pc_z0], [sw_x1 - 0.1, pc_z0], [sw_x1 - 0.1, zs], [shelly_x0 + pc_reach, zs], [shelly_x0 + pc_reach, zs + 3],
                     [sw_x1 - 0.1 - pc_wall, zs + 3], [sw_x1 - 0.1 - pc_wall, pc_z0 + pc_t], [pc_xa, pc_z0 + pc_t]]);
        translate([pc_sx, pc_sy, pc_z0]) csk_hole(pc_t);
    }
}

// --- Wagos: four open-topped bays, one bar over all of them
module wago_bays() {
    zw = wb_top - 1;
    difference() {
        translate([wb_x0 - wb_wall, wall_t - eps, floor_t - eps])
            cube([wb_d + wb_wall + wb_lip_t, wb_y(3) + wb_t + wb_wall - wall_t + eps, zw - floor_t + eps]);
        for (k = [0 : 3]) let (z = k == 3 ? wb_top - wb_l3 : floor_t) {
            translate([wb_x0, wb_y(k), z]) cube([wb_d, wb_t, 40]);
            translate([wb_x0, wb_y(k) + wb_lip, z]) cube([wb_d + 5, wb_t - 2 * wb_lip, 40]);
        }
    }
    translate([wb_bar_x0, wb_y(3) + wb_t + wb_wall - eps, floor_t - eps]) cube([wb_bar_w, wb_sy + 4.2 - wb_y(3) - wb_t - wb_wall, wb_top - 0.3 - floor_t]);
}
// Its rear end tucks into a pocket in the rear wall, one screw holds the other end.
module wago_bar() {
    difference() {
        translate([wb_bar_x0 + 0.2, wall_t - 1.3, wb_top]) cube([wb_bar_w - 0.4, wb_sy + 4.2 - wall_t + 1.3, wb_bar_t]);
        translate([wb_bar_x0 + wb_bar_w / 2, wb_sy, wb_top]) csk_hole(wb_bar_t);
    }
}

// --- CT: plinth and post built in; a sliding jaw and a bar through the CT's window
ct_bx0 = 37; ct_bx1 = 95; ct_by0 = 7.5; ct_by1 = 36.5;
module ct_seat() {
    translate([ct_bx0, ct_by0, floor_t - eps]) cube([ct_bx1 - ct_bx0, ct_by1 - ct_by0, ct_z0 - floor_t + eps]);
    translate([ct_bx0, ct_by0, floor_t - eps]) cube([ct_x0 - ct_bx0, ct_by1 - ct_by0, ct_post_top - floor_t + eps]);
}
module ct_jaw(dep = ct_dep) {
    x = ct_x0 + dep;
    difference() {
        union() {
            translate([x, 16, ct_z0]) cube([ct_jaw_l, 12, ct_post_top - ct_z0]);
            translate([x, 16, ct_z0]) cube([ct_jaw_l, 20.2, ct_foot_h]);
        }
        translate([x + ct_jaw_s, ct_foot_y, ct_z0]) csk_hole(ct_foot_h);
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

// --- MAX6675: pedestal, shelf and edge strips on the pocket's rear wall
module max_pedestal() {
    x0 = ma_end_x - ma_brd_l - 0.5;
    zs = ma_hole_z - ma_shelf;
    w = lv_y_low - eps;
    // shelf under the board, 45 degrees below
    yz_extrude(x0, ma_end_x) polygon([[w, zs - 1.4 - ma_ped - 1.4], [ma_ped_y + 1.4, zs - 1], [ma_ped_y + 1.4, zs], [w, zs]]);
    // round the hole
    translate([ma_hole_x - 9, w, zs - eps]) cube([14, ma_ped + eps, 2 * ma_shelf]);
    // behind the terminal block's two edges: takes the screwdriver's push, free of the solder tails
    translate([ma_hole_x, w, zs - eps]) cube([ma_end_x - ma_hole_x, ma_ped + eps, 1.4]);
    yz_extrude(ma_hole_x, ma_end_x) polygon([[w, ma_hole_z + 6.7 - ma_ped - 0.3], [ma_ped_y, ma_hole_z + 6.7], [ma_ped_y, ma_hole_z + ma_shelf], [w, ma_hole_z + ma_shelf]]);
}

// --- Probe lead clamp inside the thermocouple hole: one screw squeezes the
// braided lead, 3 to 5 mm, between two V grooves; the top's heel stands on the floor
tl_x0 = 170; tl_x1 = 180.6; tl_y0 = 113.3; tl_y1 = 123.7;
tl_z = 13; tl_v = 2.2; tl_g = 0.55; tl_t = 4.2; tl_sx = 175.3; tl_sy = 121.2;
module tl_groove() { yz_extrude(tl_x0 - 1, tl_x1 + 1) translate([tc_gland_y, 0]) rotate(45) square(tl_v * sqrt(2), center = true); }
module lead_clamp_base() {
    difference() {
        translate([tl_x0, tl_y0, floor_t - eps]) cube([dc_x_max + eps - tl_x0, tl_y1 - tl_y0, tl_z - floor_t + eps]);
        translate([0, 0, tl_z]) tl_groove();
    }
}
module lead_clamp() {
    difference() {
        union() {
            translate([tl_x0, 109.8, tl_z + tl_g]) cube([tl_x1 - tl_x0, 124.6 - 109.8, tl_t]);
            translate([tl_x0, 109.8, floor_t + 0.1]) cube([tl_x1 - tl_x0, 3.2, tl_z + tl_g - floor_t]);
        }
        translate([0, 0, tl_z + tl_g]) tl_groove();
        translate([tl_sx, tl_sy, tl_z + tl_g]) csk_hole(tl_t);
    }
}

// Pilots, slots and notches cut into the shell. None goes through the floor or a wall.
module mount_cuts() {
    for (x = hb_sx) translate([x, hb_sy, hb_top - 9]) cylinder(d = add_pilot, h = 9 + eps);
    translate([pc_sx, pc_sy, pc_z0 - 9.2]) cylinder(d = add_pilot, h = 9 + 1);
    translate([wb_bar_x0 + wb_bar_w / 2, wb_sy, wb_top - 10]) cylinder(d = add_pilot, h = 11);
    translate([wb_bar_x0 - 0.1, wall_t - 1.6, wb_top - 0.2]) cube([wb_bar_w + 0.2, 1.6 + eps, wb_bar_t + 0.7]);
    // CT: bar screw, jaw slot, and the CT's own leads out through the post
    translate([ct_bx0 + 3.75, ct_yc, ct_post_top - 11]) cylinder(d = add_pilot, h = 11 + eps);
    hull() for (d = [ct_dep_min, ct_dep_max]) translate([ct_x0 + d + ct_jaw_s, ct_foot_y, ct_z0 - 6]) cylinder(d = ct_slot_w, h = 6 + eps);
    translate([ct_bx0 - 1, ct_yc - 6, ct_z0]) cube([ct_x0 - ct_bx0 + 1 + eps, 12, 5]);
    // MAX6675 screw slot, blind: the pocket wall stays whole
    hull() for (d = [-ma_adj[0], ma_adj[1]]) translate([ma_hole_x + d, lv_y_low + 0.2, ma_hole_z]) rotate([-90, 0, 0]) cylinder(d = ma_slot_w, h = 10);
    translate([tl_sx, tl_sy, tl_z - 9]) cylinder(d = add_pilot, h = 9 + eps);
}

// Every mount screw: head position, driver from "up" or "front". Read by verify_enclosure.py
for (d = [
    ["CT bar into the post", ct_bx0 + 3.75, ct_yc, ct_bar_z + ct_bar_h, "up", "M3x16 csk"],
    ["CT bar into the jaw", ct_x0 + ct_dep + ct_jaw_s, ct_yc, ct_bar_z + ct_bar_h, "up", "M3x16 csk"],
    ["CT jaw into the plinth", ct_x0 + ct_dep + ct_jaw_s, ct_foot_y, ct_z0 + ct_foot_h, "up", "M3x10 csk"],
    ["Wago bar", wb_bar_x0 + wb_bar_w / 2, wb_sy, wb_top + wb_bar_t, "up", "M3x10 csk"],
    ["5 V and Shelly clamp", pc_sx, pc_sy, pc_z0 + pc_t, "up", "M3x10 csk"],
    ["heatsink bar 1", hb_sx[0], hb_sy, heatsink_top_z + hb_t, "up", "M3x10 csk"],
    ["heatsink bar 2", hb_sx[1], hb_sy, heatsink_top_z + hb_t, "up", "M3x10 csk"],
    ["probe lead clamp", tl_sx, tl_sy, tl_z + tl_g + tl_t, "up5", "M3x10 csk"],
    ["MAX6675 board", ma_hole_x, ma_ped_y + ma_brd_t + 2.6, ma_hole_z, "front", "M3x6 pan"],
]) echo(str("DRV|", d[0], "|", d[1], "|", d[2], "|", d[3], "|", d[4], "|", d[5]));
module retainers() { heatsink_bar(); side_clamp(); wago_bar(); ct_jaw(); ct_bar(); lead_clamp(); }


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
    ["shelly", [shelly_x0, shelly_y0, floor_t], [shelly_x1, shelly_y1, floor_t + shelly_h]],
    // wires straight out of the Shelly's terminals (its two ends are solid case)
    ["shelly_wires", [shelly_x0 + 2, shelly_y0 - 12, floor_t + 3.4], [shelly_x1 - 2, shelly_y0, floor_t + shelly_h - 3.4]],
    ["psu_5v", [psu_x0, psu_y0, psu_z0], [psu_x0 + psu_l, psu_y1, psu_z1]],
    // its pins sit near the two ends; the front stop stands between them
    ["psu_5v_leads_dc", [psu_x0, psu_y0 - psu_pin_zone, psu_z0], [psu_x0 + 12, psu_y0, psu_z1]],
    ["psu_5v_leads_ac", [psu_x0 + psu_l - 12, psu_y0 - psu_pin_zone, psu_z0], [psu_x0 + psu_l, psu_y0, psu_z1]],
    ["kp200_body", [kp_center_x - kp_body_x / 2, kp_center_y - kp_body_y / 2, kp_bottom_z],
                   [kp_center_x + kp_body_x / 2, kp_center_y + kp_body_y / 2, shell_h]],
    // Wagos on their ends, and the channel in front of their wire entries
    for (k = [0 : 2]) [str("wago_415_", k + 1), [wb_x0 + 0.2, wb_y(k) + 0.2, floor_t], [wb_x0 + 18.8, wb_y(k) + 8.6, wb_top - 0.02]],
    ["wago_413", [wb_x0 + 0.2, wb_y(3) + 0.2, wb_top - wb_l3], [wb_x0 + 18.8, wb_y(3) + 8.6, wb_top - 0.04]],
    ["wago_wires", [wb_x1 + wb_lip_t + 0.1, wall_t, floor_t], [dc_x_max, wb_y(3) + wb_t, 42]],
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
    // window beside the MAX6675 board the STEP's tallest part reaches back to Y 129.79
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
    // v13.5: MAX6675 board upright on its pedestal, terminal block, plugs on its bent header, thermocouple fork lugs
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
