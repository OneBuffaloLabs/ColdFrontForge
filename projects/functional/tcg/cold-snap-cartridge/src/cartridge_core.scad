// =============================================================================
// Cold Snap Cartridge — Shared Parametric Core Module
// =============================================================================
// Single source of truth for both Base (35pt toploader) and Pro (PSA/TAG slab)
// cartridge display frames:
//   - Outer silhouette with corner fillets and top-right cartridge notch
//   - Cold Snap Tag™ 5x2 mm 3-rib crush magnet socket
//   - Recessed oval pill cove with optional embossed bold-italic text
//   - Horizontal grip grooves stopping cleanly outside the pill rim
//   - Beveled viewing window and recessed vertical side rails
// =============================================================================

module cartridge_stadium_2d(w, h) {
    r = h / 2;
    offset_x = (w - h) / 2;
    hull() {
        translate([-offset_x, 0]) circle(r = r, $fn = 48);
        translate([ offset_x, 0]) circle(r = r, $fn = 48);
    }
}

module cartridge_outline_2d(cart_w, cart_h, corner_r = 0.5, notch_w = 7.0, notch_h = 5.0, eps = 0.02) {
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
                    square([notch_w + corner_r + eps, notch_h + corner_r + eps]);
    }
}

// -----------------------------------------------------------------------------
// Cold Snap Tag™ 3-Rib Crush Socket (5x2 mm Neodymium Disc)
// Origin at pocket opening (z = 0), extending +Z to depth
// -----------------------------------------------------------------------------
module cartridge_magnet_crush_socket(
    outer_d = 5.30,
    tip_d   = 4.85,
    rib_w   = 0.80,
    depth   = 2.00,
    eps     = 0.02
) {
    outer_r    = outer_d / 2;
    tip_r      = tip_d / 2;
    rib_half_w = rib_w / 2;
    difference() {
        // Outer relief bore (absorbs displaced plastic & CA glue)
        cylinder(d = outer_d, h = depth, $fn = 36);
        // 3 triangular crush ribs spaced 120° apart
        for (ang = [0, 120, 240]) {
            rotate([0, 0, ang])
                linear_extrude(height = depth + 2 * eps)
                    translate([0, -eps])
                        polygon([
                            [-rib_half_w, outer_r + eps],
                            [ rib_half_w, outer_r + eps],
                            [0,           tip_r]
                        ]);
        }
    }
}

module cartridge_pill_cove_cutter(
    pill_cx,
    pill_cy,
    pill_outer_w,
    pill_outer_h,
    pill_inner_w,
    pill_inner_h,
    pill_floor_z,
    top_z,
    eps = 0.02
) {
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
                    linear_extrude(height = eps)
                        cartridge_stadium_2d(w0, h0);
                translate([0, 0, z1])
                    linear_extrude(height = eps)
                        cartridge_stadium_2d(w1, h1);
            }
        }
        // Extend cleanly past top face
        translate([0, 0, cove_h - eps])
            linear_extrude(height = 2 * eps)
                cartridge_stadium_2d(pill_outer_w, pill_outer_h);
    }
}

module cartridge_bottom_shell(
    cart_w,
    cart_h,
    bottom_z,
    corner_r,
    notch_w,
    notch_h,
    pocket_x,
    pocket_y,
    pocket_w,
    pocket_h,
    pocket_floor,
    slot_x,
    slot_w,
    slot_depth_y,
    slot_floor_z,
    nub_w,
    nub_h,
    enable_nub,
    mag_positions,
    mag_outer_d,
    mag_tip_d,
    mag_rib_w,
    mag_depth,
    eps = 0.02
) {
    difference() {
        // Main cartridge body
        linear_extrude(height = bottom_z)
            cartridge_outline_2d(cart_w, cart_h, corner_r, notch_w, notch_h, eps);

        // Card / slab cavity
        translate([pocket_x, pocket_y, pocket_floor])
            cube([pocket_w, pocket_h, bottom_z - pocket_floor + eps]);

        // Lower cartridge connector recess
        translate([slot_x, -eps, slot_floor_z])
            cube([slot_w, slot_depth_y + eps, bottom_z - slot_floor_z + eps]);

        // 4x corner 5x2 mm magnet crush sockets (recessed from top mating face)
        for (pos = mag_positions) {
            translate([pos[0], pos[1], bottom_z - mag_depth])
                cartridge_magnet_crush_socket(mag_outer_d, mag_tip_d, mag_rib_w, mag_depth + eps, eps);
        }
    }

    // Optional top-center retaining nub inside pocket
    if (enable_nub) {
        translate([(cart_w - nub_w) / 2, pocket_y + pocket_h - 3.0, pocket_floor - eps])
            cube([nub_w, nub_h, bottom_z - pocket_floor + eps]);
    }
}

module cartridge_top_shell(
    cart_w,
    cart_h,
    top_z,
    corner_r,
    notch_w,
    notch_h,
    win_x,
    win_y,
    win_w,
    win_h,
    win_ledge_z,
    win_bevel_w,
    rail_y_start,
    rail_y_end,
    rail_recess_w,
    rail_outer_z,
    grip_y_start,
    grip_y_end,
    grip_count,
    grip_depth,
    pill_cx,
    pill_cy,
    pill_outer_w,
    pill_outer_h,
    pill_inner_w,
    pill_inner_h,
    pill_floor_z,
    pill_text,
    pill_text_size,
    pill_text_height,
    pill_text_font,
    mag_positions,
    mag_outer_d,
    mag_tip_d,
    mag_rib_w,
    mag_depth,
    eps = 0.02
) {
    grip_span = grip_y_end - grip_y_start;
    band_h    = grip_span / (2 * grip_count - 1); // 4 grooves + 3 lands = 7 equal bands

    difference() {
        // Main faceplate body
        linear_extrude(height = top_z)
            cartridge_outline_2d(cart_w, cart_h, corner_r, notch_w, notch_h, eps);

        // Through viewing window opening
        translate([win_x, win_y, -eps])
            cube([win_w, win_h, top_z + 2 * eps]);

        // Front viewing window chamfer (left, right, bottom; vertical top edge)
        hull() {
            translate([win_x, win_y, win_ledge_z])
                cube([win_w, win_h, eps]);
            translate([win_x - win_bevel_w, win_y - win_bevel_w, top_z + eps])
                cube([win_w + 2 * win_bevel_w, win_h + win_bevel_w, eps]);
        }

        // Left vertical side rail recess
        hull() {
            translate([-eps, rail_y_start, rail_outer_z])
                cube([eps, rail_y_end - rail_y_start, top_z - rail_outer_z + eps]);
            translate([rail_recess_w, rail_y_start, top_z + eps])
                cube([eps, rail_y_end - rail_y_start, eps]);
        }

        // Right vertical side rail recess
        hull() {
            translate([cart_w, rail_y_start, rail_outer_z])
                cube([eps, rail_y_end - rail_y_start, top_z - rail_outer_z + eps]);
            translate([cart_w - rail_recess_w, rail_y_start, top_z + eps])
                cube([eps, rail_y_end - rail_y_start, eps]);
        }

        // 4 horizontal grip grooves flanking the top pill (stop cleanly at pill rim)
        difference() {
            for (i = [0 : grip_count - 1]) {
                gy = grip_y_start + (2 * i) * band_h;
                translate([-eps, gy, top_z - grip_depth])
                    cube([cart_w + 2 * eps, band_h, grip_depth + eps]);
            }
            // Keep continuous raised oval rim around pill
            translate([pill_cx, pill_cy, top_z - grip_depth - eps])
                linear_extrude(height = grip_depth + 3 * eps)
                    cartridge_stadium_2d(pill_outer_w + 2.0, pill_outer_h + 2.0);
        }

        // Recessed oval pill
        cartridge_pill_cove_cutter(
            pill_cx, pill_cy, pill_outer_w, pill_outer_h,
            pill_inner_w, pill_inner_h, pill_floor_z, top_z, eps
        );

        // 4x corner 5x2 mm magnet crush sockets (recessed from Z = 0 mating face up)
        for (pos = mag_positions) {
            translate([pos[0], pos[1], -eps])
                cartridge_magnet_crush_socket(mag_outer_d, mag_tip_d, mag_rib_w, mag_depth + eps, eps);
        }
    }

    // Embossed pill lettering (set pill_text = "" for a blank pill)
    if (len(pill_text) > 0) {
        translate([pill_cx, pill_cy, pill_floor_z - eps])
            linear_extrude(height = pill_text_height + eps)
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
