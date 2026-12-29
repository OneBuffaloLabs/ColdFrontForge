// =============================================================================
// Cold Snap Cartridge — Retro Magnetic 35pt Toploader Display Frame (Base)
// =============================================================================
// Sized for standard 35pt toploaders (76.0 x 101.0 x 2.0 mm raw).
// Uses shared cartridge geometry from cartridge_core.scad and 8x 5x2 mm
// neodymium disc magnets with Cold Snap Tag™ 3-rib crush sockets.
// =============================================================================

use <cartridge_core.scad>

/* [Preview / Rendering] */
part_to_render = "both"; // [both, bottom, top, assembled]
$fn = $preview ? 32 : 64;

/* [Outer Cartridge Dimensions] */
cart_w        = 89.0;
cart_h        = 131.0;
corner_r      = 0.5;
notch_w       = 7.0;
notch_h       = 5.0;
bottom_z      = 6.5;
top_z         = 5.5;

/* [Bottom Shell — Toploader Pocket] */
pocket_w      = 76.5;   // Fits 76.0–76.2 mm 35pt toploader (snug, matches Cold Snap Slab)
pocket_h      = 102.0;  // Fits 101.0–101.6 mm 35pt toploader (snug, matches Cold Snap Slab)
pocket_x      = (cart_w - pocket_w) / 2; // 6.25 mm left/right walls (centered)
pocket_y      = 15.0;   // Y = 15.0 .. 117.0
pocket_floor  = 4.0;    // 2.5 mm pocket depth inside 6.5 mm shell (fits 2.0 mm toploader + 0.5 mm)

// Lower cartridge connector recess
slot_x        = 8.0;
slot_w        = 73.0;   // X = 8.0 .. 81.0
slot_depth_y  = 3.5;    // Y = 0.0 .. 3.5
slot_floor_z  = 2.0;

// Retaining nub disabled (pocket seats toploader snugly by full perimeter)
enable_nub    = false;
nub_w         = 5.0;    // X = 42.0 .. 47.0
nub_h         = 2.0;    // Y = 117.0 .. 119.0

/* [Top Shell — Window & Bevels] */
win_x         = 12.0;
win_y         = 16.0;
win_w         = 65.0;   // X = 12.0 .. 77.0
win_h         = 92.0;   // Y = 16.0 .. 108.0
win_ledge_z   = 3.0;    // Straight wall height before front bevel
win_bevel_w   = 4.0;    // Left, right, and bottom chamfer width

/* [Top Shell — Raised Side Rails] */
rail_y_start  = 7.0;
rail_y_end    = 98.0;
rail_recess_w = 4.0;    // X = 0..4 and X = 85..89
rail_outer_z  = 3.0;

/* [Top Shell — Grip Grooves] */
grip_y_start  = 110.5;
grip_y_end    = 123.5;
grip_count    = 4;
grip_depth    = 1.5;    // Cuts from top_z (5.5) down to 4.0

/* [Top Shell — Recessed Oval Pill] */
pill_cx          = cart_w / 2;
pill_cy          = 117.0;
pill_outer_w     = 54.88;
pill_outer_h     = 13.0;   // Matches grip groove Y span (110.5 .. 123.5)
pill_inner_w     = 47.0;
pill_inner_h     = 7.0;
pill_floor_z     = 3.0;    // Pill cavity floor (2.5 mm deep)
pill_variant     = "card-rom"; // [card-rom, cold-snap, blank]
pill_text        = (pill_variant == "card-rom")  ? "CARD ROM"  :
                   (pill_variant == "cold-snap") ? "COLD SNAP" :
                                                   "";
pill_text_size   = 5.2;    // >= 3.70 mm FDM nozzle minimum
pill_text_height = 2.0;    // Raised inside pill (Z = 3.0 .. 5.0)
pill_text_font   = "Arial:style=Bold Italic";

/* [Cold Snap Tag™ 5x2 mm Magnet Crush Sockets] */
mag_outer_d   = 5.30;   // Outer relief cavity diameter
mag_tip_d     = 4.85;   // 3-rib inscribed grip diameter
mag_rib_w     = 0.80;   // Triangular crush rib base width
mag_depth     = 2.00;   // Blind bore depth for 5x2 mm disc magnet
mag_positions = [
    [5.0,  126.0],      // Top-left
    [77.0, 126.0],      // Top-right (shifted left to clear cartridge notch)
    [4.0,  4.0],        // Bottom-left
    [85.0, 4.0]         // Bottom-right
];

/* [Hidden] */
EPS = 0.02;

if (part_to_render == "bottom") {
    cartridge_bottom_shell(
        cart_w, cart_h, bottom_z, corner_r, notch_w, notch_h,
        pocket_x, pocket_y, pocket_w, pocket_h, pocket_floor,
        slot_x, slot_w, slot_depth_y, slot_floor_z,
        nub_w, nub_h, enable_nub,
        mag_positions, mag_outer_d, mag_tip_d, mag_rib_w, mag_depth, EPS
    );
} else if (part_to_render == "top") {
    cartridge_top_shell(
        cart_w, cart_h, top_z, corner_r, notch_w, notch_h,
        win_x, win_y, win_w, win_h, win_ledge_z, win_bevel_w,
        rail_y_start, rail_y_end, rail_recess_w, rail_outer_z,
        grip_y_start, grip_y_end, grip_count, grip_depth,
        pill_cx, pill_cy, pill_outer_w, pill_outer_h, pill_inner_w, pill_inner_h, pill_floor_z,
        pill_text, pill_text_size, pill_text_height, pill_text_font,
        mag_positions, mag_outer_d, mag_tip_d, mag_rib_w, mag_depth, EPS
    );
} else if (part_to_render == "assembled") {
    color("#8c969e")
        cartridge_bottom_shell(
            cart_w, cart_h, bottom_z, corner_r, notch_w, notch_h,
            pocket_x, pocket_y, pocket_w, pocket_h, pocket_floor,
            slot_x, slot_w, slot_depth_y, slot_floor_z,
            nub_w, nub_h, enable_nub,
            mag_positions, mag_outer_d, mag_tip_d, mag_rib_w, mag_depth, EPS
        );
    color("#a8b2ba")
        translate([0, 0, bottom_z])
            cartridge_top_shell(
                cart_w, cart_h, top_z, corner_r, notch_w, notch_h,
                win_x, win_y, win_w, win_h, win_ledge_z, win_bevel_w,
                rail_y_start, rail_y_end, rail_recess_w, rail_outer_z,
                grip_y_start, grip_y_end, grip_count, grip_depth,
                pill_cx, pill_cy, pill_outer_w, pill_outer_h, pill_inner_w, pill_inner_h, pill_floor_z,
                pill_text, pill_text_size, pill_text_height, pill_text_font,
                mag_positions, mag_outer_d, mag_tip_d, mag_rib_w, mag_depth, EPS
            );
} else {
    // "both": print-ready side-by-side layout on Z = 0
    cartridge_bottom_shell(
        cart_w, cart_h, bottom_z, corner_r, notch_w, notch_h,
        pocket_x, pocket_y, pocket_w, pocket_h, pocket_floor,
        slot_x, slot_w, slot_depth_y, slot_floor_z,
        nub_w, nub_h, enable_nub,
        mag_positions, mag_outer_d, mag_tip_d, mag_rib_w, mag_depth, EPS
    );
    translate([cart_w + 10.0, 0, 0])
        cartridge_top_shell(
            cart_w, cart_h, top_z, corner_r, notch_w, notch_h,
            win_x, win_y, win_w, win_h, win_ledge_z, win_bevel_w,
            rail_y_start, rail_y_end, rail_recess_w, rail_outer_z,
            grip_y_start, grip_y_end, grip_count, grip_depth,
            pill_cx, pill_cy, pill_outer_w, pill_outer_h, pill_inner_w, pill_inner_h, pill_floor_z,
            pill_text, pill_text_size, pill_text_height, pill_text_font,
            mag_positions, mag_outer_d, mag_tip_d, mag_rib_w, mag_depth, EPS
        );
}
