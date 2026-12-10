// =============================================================================
// Cold Front Forge - MX Clicker Fit & Tolerance Test Jig
// =============================================================================
// Fast ~15-minute test print (~3-4 g) to verify Kailh Box / MX switch snap-in
// fit, stem engagement, Box collar clearance, and cap-to-base travel clearance
// before running a full multi-color clicker print.
// =============================================================================

use <mx_clicker.scad>

/* [Preview / Rendering] */
render_mode = "plate"; // [plate, base, cap, assembly]
$fn = $preview ? 32 : 64;

/* [Test Coupon Dimensions] */
// Test cap square width (mm)
cap_w = 20.0;
// Corner rounding radius (mm)
corner_r = 2.0;
// Radial clearance between cap and inner base wall (mm)
cap_shroud_clearance = 0.70;
// Outer base wall thickness (mm)
shroud_wall = 2.0;

/* [Cap & Stem Geometry (Matches charging-wing-clicker)] */
cap_t = 6.77;
cap_face_t = 2.0;
cap_pocket_inner_w = 12.6;
cap_pocket_outer_w = 14.8;
cap_pocket_taper_h = 3.73;
stem_od = 5.4;
stem_h = 4.77;
stem_slit_w = 1.32;

/* [Base & Socket Geometry] */
base_floor_h = 12.0;
shroud_h = 8.6;
plate_clearance = 0.15;

/* [Plate Layout] */
plate_spacing = 28.0;
EPS = 0.01;

module rounded_square_2d(w, r) {
  offset(r = r)
    square([w - 2 * r, w - 2 * r], center = true);
}

module jig_base() {
  inner_w = cap_w + 2 * cap_shroud_clearance;
  outer_w = inner_w + 2 * shroud_wall;

  difference() {
    // Outer base body
    linear_extrude(height = base_floor_h + shroud_h)
      rounded_square_2d(outer_w, corner_r + shroud_wall);

    // Upper pocket around cap
    translate([0, 0, base_floor_h])
      linear_extrude(height = shroud_h + EPS)
        rounded_square_2d(inner_w, corner_r + cap_shroud_clearance);

    // 14.0 x 14.0 mm (+ clearance) snap-in switch socket
    translate([0, 0, base_floor_h])
      mx_switch_socket_cutter(
        plate_opening = 14.0,
        plate_clearance = plate_clearance,
        ledge_t = 1.5,
        cavity_depth = 7.0
      );

    // Blind 5-pin bottom relief holes (1.0 mm solid bottom)
    translate([0, 0, base_floor_h - 8.5])
      mx_switch_pin_holes(depth = 2.5);
  }
}

module jig_cap() {
  pocket_h = cap_t - cap_face_t;
  taper_h = min(cap_pocket_taper_h, pocket_h);

  union() {
    difference() {
      linear_extrude(height = cap_t)
        rounded_square_2d(cap_w, corner_r);

      // Recessed tapered pocket around stem
      translate([0, 0, cap_face_t]) {
        hull() {
          translate([-cap_pocket_inner_w / 2, -cap_pocket_inner_w / 2, 0])
            cube([cap_pocket_inner_w, cap_pocket_inner_w, EPS]);
          translate([-cap_pocket_outer_w / 2, -cap_pocket_outer_w / 2, taper_h])
            cube([cap_pocket_outer_w, cap_pocket_outer_w, EPS]);
        }
        if (pocket_h > taper_h) {
          translate([-cap_pocket_outer_w / 2, -cap_pocket_outer_w / 2, taper_h])
            cube([cap_pocket_outer_w, cap_pocket_outer_w, pocket_h - taper_h + EPS]);
        }
      }
    }

    // Kailh Box-compatible stem inside pocket
    translate([0, 0, cap_face_t - EPS])
      mx_box_stem(
        stem_od = stem_od,
        stem_h = stem_h + EPS,
        stem_slit_w = stem_slit_w
      );
  }
}

if (render_mode == "plate") {
  jig_base();
  translate([plate_spacing, 0, 0])
    jig_cap();
} else if (render_mode == "base") {
  jig_base();
} else if (render_mode == "cap") {
  jig_cap();
} else if (render_mode == "assembly") {
  color("SteelBlue")
    jig_base();
  color("Coral")
    translate([0, 0, base_floor_h + 4.6 + cap_t])
      mirror([0, 0, 1])
        jig_cap();
}
