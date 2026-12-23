// =============================================================================
// Cold Snap Cartridge — Retro Magnetic 35pt Toploader Display Frame
// =============================================================================
// Faithful parametric recreation of the reference cartridge display shell
// (89.0 x 131.0 mm, two-piece magnetic clamshell) with:
//   - Blank recessed top oval pill ("CARD BOY" branding removed)
//   - 8x 5x2 mm neodymium disc magnets using the Cold Snap Tag™ 3-rib crush
//     socket (Ø5.30 mm outer relief, Ø4.85 mm rib-tip grip, 0.80 mm ribs)
// =============================================================================

/* [Preview / Rendering] */
part_to_render = "both"; // [both, bottom, top, assembled]
$fn = $preview ? 32 : 64;

/* [Outer Cartridge Dimensions] */
cart_w        = 89.0;
cart_h        = 131.0;
corner_r      = 0.5;
notch_w       = 7.0;
notch_h       = 5.0;
bottom_z      = 9.0;
top_z         = 5.5;

/* [Bottom Shell — Toploader Pocket] */
pocket_x      = 4.5;
pocket_y      = 15.0;
pocket_w      = 80.0;   // X = 4.5 .. 84.5 (fits 76x101mm 35pt toploader + clearance)
pocket_h      = 105.0;  // Y = 15.0 .. 120.0
pocket_floor  = 5.5;    // 3.5 mm pocket depth inside 9.0 mm shell

// Lower cartridge connector recess
slot_x        = 8.0;
slot_w        = 73.0;   // X = 8.0 .. 81.0
slot_depth_y  = 3.5;    // Y = 0.0 .. 3.5
slot_floor_z  = 2.0;

// Top-center retaining nub inside toploader pocket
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
pill_variant    = "card-rom"; // [card-rom, cold-snap, blank]
pill_text        = (pill_variant == "card-rom")  ? "CARD ROM"  :
                   (pill_variant == "cold-snap") ? "COLD SNAP" :
                                                   "";
pill_text_size   = 5.2;    // >= 3.70 mm FDM nozzle minimum
pill_text_height = 2.0;    // Raised inside pill (Z = 3.0 .. 5.0, slightly recessed below rim)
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

// -----------------------------------------------------------------------------
// 2D Helper Profiles
// -----------------------------------------------------------------------------
module stadium_2d(w, h) {
    r = h / 2;
    offset_x = (w - h) / 2;
    hull() {
        translate([-offset_x, 0]) circle(r = r, $fn = 48);
        translate([ offset_x, 0]) circle(r = r, $fn = 48);
    }
}

module cartridge_outline_2d() {
    difference() {
        // Base outer rectangle with crisp corner fillets
        hull() {
            for (px = [corner_r, cart_w - corner_r])
                for (py = [corner_r, cart_h - corner_r])
                    translate([px, py])
                        circle(r = corner_r, $fn = 24);
        }
        // Top-right cartridge notch (rounded inner corner)
        translate([cart_w - notch_w, cart_h - notch_h])
            offset(r = corner_r, $fn = 24)
                offset(r = -corner_r)
                    square([notch_w + corner_r + EPS, notch_h + corner_r + EPS]);
    }
}

// -----------------------------------------------------------------------------
// Cold Snap Tag™ 3-Rib Crush Socket (5x2 mm Neodymium Disc)
// Origin at pocket opening (z = 0), extending +Z to depth
// -----------------------------------------------------------------------------
module magnet_crush_socket(depth = mag_depth) {
    outer_r = mag_outer_d / 2;
    tip_r   = mag_tip_d / 2;
    rib_half_w = mag_rib_w / 2;
    difference() {
        // Outer relief bore (absorbs displaced plastic & CA glue)
        cylinder(d = mag_outer_d, h = depth, $fn = 36);
        // 3 triangular crush ribs spaced 120° apart
        for (ang = [0, 120, 240]) {
            rotate([0, 0, ang])
                linear_extrude(height = depth + 2 * EPS)
                    translate([0, -EPS])
                        polygon([
                            [-rib_half_w, outer_r + EPS],
                            [ rib_half_w, outer_r + EPS],
                            [0,           tip_r]
                        ]);
        }
    }
}

// -----------------------------------------------------------------------------
// Bottom Half — Rear Housing (flat back at Z = 0, mating face at Z = 9.0)
// -----------------------------------------------------------------------------
module cartridge_bottom() {
    difference() {
        // Main cartridge body
        linear_extrude(height = bottom_z)
            cartridge_outline_2d();

        // Toploader cavity
        translate([pocket_x, pocket_y, pocket_floor])
            cube([pocket_w, pocket_h, bottom_z - pocket_floor + EPS]);

        // Lower cartridge connector recess
        translate([slot_x, -EPS, slot_floor_z])
            cube([slot_w, slot_depth_y + EPS, bottom_z - slot_floor_z + EPS]);

        // 4x corner 5x2 mm magnet crush sockets (recessed from Z = 9.0 down)
        for (pos = mag_positions) {
            translate([pos[0], pos[1], bottom_z - mag_depth])
                magnet_crush_socket(mag_depth + EPS);
        }
    }

    // Top-center retaining nub inside pocket (solid from floor for clean print)
    translate([(cart_w - nub_w) / 2, pocket_y + pocket_h - 3.0, pocket_floor - EPS])
        cube([nub_w, nub_h, bottom_z - pocket_floor + EPS]);
}

// -----------------------------------------------------------------------------
// Top Half — Front Faceplate (flat mating face at Z = 0, front face at Z = 5.5)
// -----------------------------------------------------------------------------
module pill_cove_cutter() {
    // Smooth concave quarter-round pill cavity with flat empty floor at pill_floor_z
    cove_h = top_z - pill_floor_z;
    steps  = $preview ? 8 : 16;
    translate([pill_cx, pill_cy, pill_floor_z]) {
        for (i = [0 : steps - 1]) {
            t0 = i / steps;
            t1 = (i + 1) / steps;
            z0 = cove_h * (1 - cos(t0 * 90));
            z1 = cove_h * (1 - cos(t1 * 90));
            s0 = sin(t0 * 90);
            s1 = sin(t1 * 90);
            w0 = pill_inner_w + (pill_outer_w - pill_inner_w) * s0;
            h0 = pill_inner_h + (pill_outer_h - pill_inner_h) * s0;
            w1 = pill_inner_w + (pill_outer_w - pill_inner_w) * s1;
            h1 = pill_inner_h + (pill_outer_h - pill_inner_h) * s1;
            hull() {
                translate([0, 0, z0])
                    linear_extrude(height = EPS)
                        stadium_2d(w0, h0);
                translate([0, 0, z1])
                    linear_extrude(height = EPS)
                        stadium_2d(w1, h1);
            }
        }
        // Extend cleanly past top face
        translate([0, 0, cove_h - EPS])
            linear_extrude(height = 2 * EPS)
                stadium_2d(pill_outer_w, pill_outer_h);
    }
}

module window_bevel_cutter() {
    // Outer opening tapers from win_ledge_z up to top_z across left, right, and bottom
    hull() {
        translate([win_x, win_y, win_ledge_z])
            cube([win_w, win_h, EPS]);
        translate([win_x - win_bevel_w, win_y - win_bevel_w, top_z + EPS])
            cube([win_w + 2 * win_bevel_w, win_h + win_bevel_w, EPS]);
    }
}

module cartridge_top() {
    grip_span = grip_y_end - grip_y_start;
    band_h    = grip_span / (2 * grip_count - 1); // 4 grooves + 3 lands = 7 equal bands

    difference() {
        // Main faceplate body
        linear_extrude(height = top_z)
            cartridge_outline_2d();

        // Through viewing window opening
        translate([win_x, win_y, -EPS])
            cube([win_w, win_h, top_z + 2 * EPS]);

        // Front viewing window chamfer (left, right, bottom)
        window_bevel_cutter();

        // Left vertical side rail recess
        hull() {
            translate([-EPS, rail_y_start, rail_outer_z])
                cube([EPS, rail_y_end - rail_y_start, top_z - rail_outer_z + EPS]);
            translate([rail_recess_w, rail_y_start, top_z + EPS])
                cube([EPS, rail_y_end - rail_y_start, EPS]);
        }

        // Right vertical side rail recess
        hull() {
            translate([cart_w, rail_y_start, rail_outer_z])
                cube([EPS, rail_y_end - rail_y_start, top_z - rail_outer_z + EPS]);
            translate([cart_w - rail_recess_w, rail_y_start, top_z + EPS])
                cube([EPS, rail_y_end - rail_y_start, EPS]);
        }

        // 4 horizontal grip grooves flanking the top pill (stop cleanly at pill rim)
        difference() {
            for (i = [0 : grip_count - 1]) {
                gy = grip_y_start + (2 * i) * band_h;
                translate([-EPS, gy, top_z - grip_depth])
                    cube([cart_w + 2 * EPS, band_h, grip_depth + EPS]);
            }
            // Keep continuous raised oval rim around pill
            translate([pill_cx, pill_cy, top_z - grip_depth - EPS])
                linear_extrude(height = grip_depth + 3 * EPS)
                    stadium_2d(pill_outer_w + 2.0, pill_outer_h + 2.0);
        }

        // Recessed oval pill
        pill_cove_cutter();

        // 4x corner 5x2 mm magnet crush sockets (recessed from Z = 0 mating face up)
        for (pos = mag_positions) {
            translate([pos[0], pos[1], -EPS])
                magnet_crush_socket(mag_depth + EPS);
        }
    }

    // Embossed pill lettering (set pill_text = "" for a blank pill)
    if (len(pill_text) > 0) {
        translate([pill_cx, pill_cy, pill_floor_z - EPS])
            linear_extrude(height = pill_text_height + EPS)
                text(
                    pill_text,
                    size    = pill_text_size,
                    font    = pill_text_font,
                    halign  = "center",
                    valign  = "center",
                    spacing = 1.08
                );
    }
}

// -----------------------------------------------------------------------------
// Build Dispatcher
// -----------------------------------------------------------------------------
if (part_to_render == "bottom") {
    cartridge_bottom();
} else if (part_to_render == "top") {
    cartridge_top();
} else if (part_to_render == "assembled") {
    color("#8c969e") cartridge_bottom();
    color("#a8b2ba") translate([0, 0, bottom_z]) cartridge_top();
} else {
    // "both": print-ready side-by-side layout on Z = 0
    cartridge_bottom();
    translate([cart_w + 10.0, 0, 0])
        cartridge_top();
}
