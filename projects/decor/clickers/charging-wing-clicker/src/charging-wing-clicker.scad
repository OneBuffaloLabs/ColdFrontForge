// =============================================================================
// Charging Wing Clicker - 2-Part Multicolor Kailh Box Jade Fidget Clicker
// =============================================================================
// Flush-inlay single-piece multicolor top cap (white, orange, green all flush
// at the same face level for CFS/AMS printing; printed face-down) + hollowish
// shrouded bottom base housing a 14x14 mm Kailh Box Jade switch in the middle.
// =============================================================================

use <../../../../helpers/clicker/mx_clicker.scad>

/* [Preview / Rendering] */
render_mode = "exploded"; // [all, exploded, cap, cap_white, cap_orange, cap_green, base, base_keychain]
// Orientation in XY plane (horizontal aligns long axis with X)
display_orientation = "horizontal"; // [horizontal, vertical]
// Extra Z separation between shroud top and cap in "exploded" view (mm)
exploded_gap = 18.0;
$fn = $preview ? 32 : 96;

/* [Core Dimensions] */
// Target overall height of the wing + celery artwork (mm)
target_height = 50.0;
// Outer white rim border around the artwork (mm)
border_thickness = 1.8;
// Morphological closing radius to bridge the gap between wing and celery
base_fill_gap = 4.0;

/* [Top Cap (Flush CFS / AMS Multicolor, Printed Face-Down)] */
// Total height of the cap (mm; 2.0 mm solid top + 4.77 mm recessed switch pocket)
cap_t = 6.77;
// Solid top face thickness above the recessed stem pocket (mm)
cap_face_t = 2.0;
// Depth of flush orange/green color bodies from the face (mm; ~4 layers @ 0.2 mm)
inlay_depth = 0.8;
// Tapered underside pocket around stem (matches obj_1_top_cap.stl)
cap_pocket_inner_w = 12.6;
cap_pocket_outer_w = 14.8;
cap_pocket_taper_h = 3.73;
// Preview Z-offset of cap bottom rim above switch plate in "all" mode (mm)
cap_preview_z = 4.6;

/* [Bottom Base (Hollowish Shrouded Shell)] */
// Lower base height up to switch mounting plate (mm; leaves 1.0 mm solid bottom below blind pin holes)
base_floor_h = 12.0;
// Upper shroud wall height above the switch mounting plate (mm; cap sits inside shroud, ~2.8 mm proud)
shroud_h = 8.6;
// Radial clearance between top cap outer edge and inner shroud wall (mm)
cap_shroud_clearance = 0.70;
// Outer shroud wall thickness (mm)
shroud_wall = 2.0;
// Switch center in scaled XY (centered in main wing body so 14.8 mm cap pocket has >=3 mm walls)
switch_pos = [0.5, -4.0];

/* [Kailh Box Stem] */
// Kailh Box stem outer diameter (mm; <= 5.4 mm clears protective collar)
stem_od = 5.4;
// Stem height inside the recessed cap pocket (mm; flush with cap bottom rim)
stem_h = 4.77;
// Cross (+) stem slit width (mm)
stem_slit_w = 1.32;

/* [Anti-Wobble Guide & Keychain] */
enable_guide_pin = false;
// Guide pin/bore center in upper wing transition
guide_pos = [-1.2, 19.0];
guide_pin_d = 3.0;
guide_pin_h = 5.5;
guide_bore_clearance = 0.38;

enable_keychain = false;
// Keychain loop center at top edge of base
keychain_pos = [2.0, 34.0];
keychain_h = 4.0;
keychain_hole_d = 4.0;
keychain_wall = 2.5;

/* [Internal Constants] */
wing_svg = "../../../../helpers/assets/charging-wing/wing_body.svg";
celery_svg = "../../../../helpers/assets/charging-wing/celery_streak.svg";
svg_ref_width = 31.951;
svg_ref_height = 75.0;
scale_factor = target_height / svg_ref_height;
EPS = 0.01;

// =============================================================================
// 2D Vector Profiles
// =============================================================================

module wing_2d() {
  scale([scale_factor, scale_factor])
    translate([-svg_ref_width / 2, -svg_ref_height / 2])
      import(file = wing_svg, center = false);
}

module celery_2d() {
  scale([scale_factor, scale_factor])
    translate([-svg_ref_width / 2, -svg_ref_height / 2])
      import(file = celery_svg, center = false);
}

module cap_outline_2d() {
  // Bridge internal gap between wing and celery, then add outer white border
  offset(delta = border_thickness)
    offset(r = -base_fill_gap)
      offset(r = base_fill_gap)
        union() {
          wing_2d();
          celery_2d();
        }
}

module shroud_inner_2d() {
  offset(delta = cap_shroud_clearance)
    cap_outline_2d();
}

module shroud_outer_2d() {
  offset(delta = shroud_wall)
    shroud_inner_2d();
}

// =============================================================================
// Top Cap Modules (Flush Multicolor, Print-Ready Face-Down at Z = 0)
// =============================================================================

module cap_white_body(with_inlay_cutout = true) {
  pocket_h = cap_t - cap_face_t;
  taper_h = min(cap_pocket_taper_h, pocket_h);

  union() {
    difference() {
      // Solid cap body
      linear_extrude(height = cap_t)
        cap_outline_2d();

      // Cut flush inlay zones out of white body so CFS/AMS bodies never overlap
      if (with_inlay_cutout) {
        translate([0, 0, -EPS])
          linear_extrude(height = inlay_depth + EPS) {
            wing_2d();
            celery_2d();
          }
      }

      // Recessed tapered pocket on underside around stem (matches obj_1_top_cap.stl)
      translate([switch_pos.x, switch_pos.y, cap_face_t]) {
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

    // Kailh Box-compatible stem inside the recessed pocket (flush with cap bottom rim)
    translate([switch_pos.x, switch_pos.y, cap_face_t - EPS])
      mx_box_stem(
        stem_od = stem_od,
        stem_h = stem_h + EPS,
        stem_slit_w = stem_slit_w
      );

    // Optional anti-wobble guide pin pointing +Z
    if (enable_guide_pin) {
      translate([guide_pos.x, guide_pos.y, cap_t - EPS])
        clicker_guide_pin(
          pin_d = guide_pin_d,
          pin_h = guide_pin_h + EPS
        );
    }
  }
}

module cap_orange_body() {
  linear_extrude(height = inlay_depth)
    wing_2d();
}

module cap_green_body() {
  linear_extrude(height = inlay_depth)
    celery_2d();
}

// =============================================================================
// Bottom Base Module (Hollowish Shrouded Shell)
// =============================================================================

module base_body(with_keychain = enable_keychain) {
  union() {
    difference() {
      // Full outer shell from Z = 0 to Z = base_floor_h + shroud_h
      linear_extrude(height = base_floor_h + shroud_h)
        shroud_outer_2d();

      // Hollow upper pocket so the top cap travels down inside the shell
      translate([0, 0, base_floor_h])
        linear_extrude(height = shroud_h + EPS)
          shroud_inner_2d();

      // 14.0 x 14.0 mm Kailh Box Jade snap-in socket & 7.0 mm housing cavity (down to Z = 3.5 mm)
      translate([switch_pos.x, switch_pos.y, base_floor_h])
        mx_switch_socket_cutter(
          plate_opening = 14.0,
          plate_clearance = 0.15,
          ledge_t = 1.5,
          cavity_depth = 7.0
        );

      // Blind 5-pin bottom relief holes (Z = 3.5 down to Z = 1.0 mm, leaving 1.0 mm solid bottom)
      translate([switch_pos.x, switch_pos.y, base_floor_h - 8.5])
        mx_switch_pin_holes(depth = 2.5);

      // Optional anti-wobble guide bore
      if (enable_guide_pin) {
        translate([guide_pos.x, guide_pos.y, base_floor_h])
          clicker_guide_bore(
            pin_d = guide_pin_d,
            clearance = guide_bore_clearance,
            bore_depth = guide_pin_h + 1.0
          );
      }
    }

    // Optional keychain attachment tab at top edge
    if (with_keychain) {
      translate([keychain_pos.x, keychain_pos.y, 0])
        rotate([0, 0, 90])
          keychain_loop(
            hole_d = keychain_hole_d,
            wall = keychain_wall,
            thickness = keychain_h,
            bridge_len = 8.0
          );
    }
  }
}

// =============================================================================
// Render / Print-Bed Assembly
// =============================================================================

orient_z = (display_orientation == "horizontal") ? 90 : 0;

rotate([0, 0, orient_z]) {
  if (render_mode == "all" || render_mode == "exploded") {
    cap_z = (render_mode == "exploded")
      ? (base_floor_h + shroud_h + exploded_gap + cap_t)
      : (base_floor_h + cap_preview_z + cap_t);

    color("White")
      base_body();
    // Flip pre-mirrored face-down cap right-side up (real-world 180 deg X-rotation)
    translate([0, 0, cap_z])
      rotate([180, 0, 0])
        mirror([0, 1, 0]) {
          color("White")
            cap_white_body(with_inlay_cutout = true);
          color("OrangeRed")
            cap_orange_body();
          color("ForestGreen")
            cap_green_body();
        }
  } else if (render_mode == "cap") {
    mirror([0, 1, 0])
      cap_white_body(with_inlay_cutout = false);
  } else if (render_mode == "cap_white") {
    mirror([0, 1, 0])
      cap_white_body(with_inlay_cutout = true);
  } else if (render_mode == "cap_orange") {
    mirror([0, 1, 0])
      cap_orange_body();
  } else if (render_mode == "cap_green") {
    mirror([0, 1, 0])
      cap_green_body();
  } else if (render_mode == "base") {
    base_body(with_keychain = enable_keychain);
  } else if (render_mode == "base_keychain") {
    base_body(with_keychain = true);
  }
}
