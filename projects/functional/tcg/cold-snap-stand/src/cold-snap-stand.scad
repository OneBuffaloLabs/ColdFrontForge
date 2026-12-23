// =============================================================================
// Cold Snap Stand — Minimalist Display Stand (Toploader / Slab / Cartridge)
// =============================================================================
// Faithful parametric recreation of the minimalist U-shaped wedge card stand
// with three size variants:
//   - "toploader": 35pt toploaders (76x101x2.0 mm, 10 deg lean)
//   - "slab":      PSA, TAG & Cold Snap Slab (up to 81.5x7.6 mm, 5 deg lean)
//   - "cartridge": Cold Snap Cartridge Base & Pro (up to 93x16.2 mm, 5 deg lean)
// =============================================================================

/* [Variant Selection] */
variant = "all"; // [toploader, slab, cartridge, all]
$fn = $preview ? 24 : 48;

/* [Hidden] */
EPS = 0.02;

// -----------------------------------------------------------------------------
// Variant Dimension Tables
// [outer_w, block_d, total_d, block_h, foot_w, foot_z0, slot_w, slot_t, slot_floor_z, slot_y_front_bot, lean_deg, edge_r]
// -----------------------------------------------------------------------------
SPEC_TOPLOADER = [88.6, 12.0,  43.15, 12.7, 10.0, 7.0, 78.6,  2.05, 9.3, 5.15, 10.0, 0.2];
SPEC_SLAB      = [91.0, 16.64, 46.36, 13.0, 11.5, 7.0, 82.6,  8.24, 4.3, 3.44,  5.0, 0.1];
SPEC_CARTRIDGE = [103.0, 25.6, 55.6,  13.0, 11.5, 7.0, 94.5, 17.2,  4.3, 3.44,  5.0, 0.1];

// -----------------------------------------------------------------------------
// Core Minimalist Stand Builder
// -----------------------------------------------------------------------------
module minimalist_stand(spec) {
    outer_w          = spec[0];
    block_d          = spec[1];
    total_d          = spec[2];
    block_h          = spec[3];
    foot_w           = spec[4];
    foot_z0          = spec[5];
    slot_w           = spec[6];
    slot_t           = spec[7];
    slot_floor_z     = spec[8];
    slot_y_front_bot = spec[9];
    lean_deg         = spec[10];
    edge_r           = spec[11];

    slot_x  = (outer_w - slot_w) / 2;
    slot_h  = block_h - slot_floor_z;
    // Extra height so tilted cutter cleanly exits top face
    cut_h   = slot_h / cos(lean_deg) + 2.0;

    difference() {
        union() {
            // Front slotted display block (crisp subtle edge fillet on top/bottom front/back)
            hull() {
                for (ry = [edge_r, block_d - edge_r])
                    for (rz = [edge_r, block_h - edge_r])
                        translate([0, ry, rz])
                            rotate([0, 90, 0])
                                cylinder(r = edge_r, h = outer_w, $fn = 16);
            }

            // Left & right rear tapered stabilizer feet (anti-tip wedge wings)
            for (fx = [0, outer_w - foot_w]) {
                translate([fx, block_d - EPS, 0])
                    rotate([0, -90, 0])
                        translate([0, 0, -foot_w])
                            linear_extrude(height = foot_w)
                                polygon([
                                    [0,       0],
                                    [foot_z0, 0],
                                    [0,       total_d - block_d + EPS]
                                ]);
            }
        }

        // Closed-end tilted card / slab / cartridge slot
        translate([slot_x, slot_y_front_bot, slot_floor_z])
            rotate([-lean_deg, 0, 0])
                cube([slot_w, slot_t, cut_h]);
    }
}

// -----------------------------------------------------------------------------
// Build Dispatcher
// -----------------------------------------------------------------------------
if (variant == "toploader") {
    minimalist_stand(SPEC_TOPLOADER);
} else if (variant == "slab") {
    minimalist_stand(SPEC_SLAB);
} else if (variant == "cartridge") {
    minimalist_stand(SPEC_CARTRIDGE);
} else {
    // "all": side-by-side preview layout on Z = 0
    minimalist_stand(SPEC_TOPLOADER);
    translate([100, 0, 0])
        minimalist_stand(SPEC_SLAB);
    translate([202, 0, 0])
        minimalist_stand(SPEC_CARTRIDGE);
}
