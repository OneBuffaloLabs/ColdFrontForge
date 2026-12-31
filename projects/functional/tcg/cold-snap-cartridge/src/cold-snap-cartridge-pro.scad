// =============================================================================
// Cold Snap Cartridge Pro — Retro Magnetic Graded Slab Display Frame
// =============================================================================
// Sized for standard PSA (80x136x6.5 mm) and TAG (80x134x6.5 mm) graded slabs
// per assets/measurements/tcg-dimensions.md.
// Uses shared cartridge geometry from cartridge_core.scad and 8x 5x2 mm
// neodymium disc magnets with Cold Snap Tag™ 3-rib crush sockets.
// =============================================================================

use <cartridge_core.scad>

/* [Preview / Rendering] */
part_to_render = "both"; // [both, bottom, top, assembled]
$fn = $preview ? 32 : 64;

/* [Outer Cartridge Dimensions] */
cart_w        = 93.0;
cart_h        = 168.0;
corner_r      = 0.5;
notch_w       = 7.0;
notch_h       = 5.0;
pocket_depth  = 7.0;    // Raw 6.5 mm slab + 0.5 mm clearance (matches Base)
pocket_floor  = 3.0;    // Sturdy rear wall
bottom_z      = pocket_floor + pocket_depth; // 10.0 mm (15.5 mm total assembled)
top_z         = 5.5;

/* [Bottom Shell — Universal PSA / TAG Slab Pocket] */
pocket_w      = 80.5;   // Raw 80.0 mm slab + 0.5 mm clearance (matches Base)
pocket_h      = 137.0;  // Raw 136.0 mm PSA slab + 1.0 mm clearance (fits TAG too; matches Base)
pocket_x      = (cart_w - pocket_w) / 2; // 6.25 mm left/right walls
pocket_y      = 15.0;   // Matches Base lower band (Y = 15.0 .. 152.0)

// Lower cartridge connector recess
slot_x        = 8.0;
slot_w        = cart_w - 16.0; // X = 8.0 .. 85.0
slot_depth_y  = 3.5;           // Y = 0.0 .. 3.5
slot_floor_z  = 2.0;

// Retaining nub disabled for slab bay (slabs seat snugly by full perimeter)
enable_nub    = false;
nub_w         = 5.0;
nub_h         = 2.0;

/* [Top Shell — Full Open Slab Window (Card + Grading Label)] */
win_w         = 73.0;   // Shows full card + PSA/TAG label width
win_h         = 128.0;  // Y = 16.0 .. 144.0
win_x         = (cart_w - win_w) / 2; // 10.0 mm
win_y         = 16.0;
win_ledge_z   = 3.0;    // Straight wall height before front bevel
win_bevel_w   = 3.5;    // Left, right, and bottom chamfer width

/* [Top Shell — Raised Side Rails] */
rail_y_start  = 7.0;
rail_y_end    = 134.0;
rail_recess_w = 4.0;
rail_outer_z  = 3.0;

/* [Top Shell — Grip Grooves] */
grip_y_start  = 147.0;  // Leaves 3.0 mm bezel above window top (144.0)
grip_y_end    = 160.0;  // 13.0 mm span matching Base proportions
grip_count    = 4;
grip_depth    = 1.5;    // Cuts from top_z (5.5) down to 4.0

/* [Top Shell — Recessed Oval Pill] */
pill_cx          = cart_w / 2;
pill_cy          = (grip_y_start + grip_y_end) / 2; // 153.5 mm
pill_outer_w     = 54.88;
pill_outer_h     = 13.0;   // Matches grip groove Y span
pill_inner_w     = 47.0;
pill_inner_h     = 7.0;
pill_floor_z     = 3.0;    // Pill cavity floor (2.5 mm deep)
pill_variant     = "slab-rom"; // [slab-rom, cold-snap, blank]
pill_text        = (pill_variant == "slab-rom")  ? "SLAB ROM"  :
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
    [5.0,                    cart_h - 5.0], // Top-left
    [cart_w - notch_w - 5.0, cart_h - 5.0], // Top-right (clears cartridge notch)
    [4.0,                    4.0],          // Bottom-left
    [cart_w - 4.0,           4.0]           // Bottom-right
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
