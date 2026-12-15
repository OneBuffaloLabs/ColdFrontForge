// =============================================================================
// Cold Front Forge - Kailh Box Jade MX Clicker Helper Library
// =============================================================================
// Standalone, `use <...>`-safe OpenSCAD helper modules for 3-pin Kailh Box Jade
// fidget clickers: snap-in switch socket cutters, Box-collar-safe stems,
// anti-wobble guide pins/bores, and keychain loop tabs.
//
// Usage:
//   use <../../helpers/clicker/mx_clicker.scad>
//
// Importing via `use <...>` emits zero root geometry.
// =============================================================================

// -----------------------------------------------------------------------------
// mx_switch_socket_cutter(...)
// -----------------------------------------------------------------------------
// Negative-space cutter to subtract from a clicker base/plate.
// Coordinate frame: Z = 0 is the top face of the switch mounting plate; geometry
// extends downward (-Z) by (ledge_t + cavity_depth) with +eps above Z = 0.
//
// Parameters:
//   plate_opening   = 14.0  Nominal MX plate cutout width/length (mm)
//   plate_clearance = 0.15  Total XY clearance added to plate_opening (mm)
//   ledge_t         = 1.5   Top snap-clip retention ledge thickness (mm)
//   cavity_depth    = 9.0   Internal clearance below ledge (~5.0 mm housing + ~4.0 mm pole/pins)
//   clip_relief_w   = 16.0  Undercut width below ledge for switch snap-clips (mm); <= opening disables
//   clip_relief_h   = 2.0   Undercut height immediately below ledge (mm)
//   eps             = 0.01  Manifold overlap epsilon (mm)
module mx_switch_socket_cutter(
  plate_opening = 14.0,
  plate_clearance = 0.15,
  ledge_t = 1.5,
  cavity_depth = 9.0,
  clip_relief_w = 16.0,
  clip_relief_h = 2.0,
  eps = 0.01
) {
  open_w = plate_opening + plate_clearance;

  union() {
    // Top 14.0 mm (+ clearance) plate opening through the 1.5 mm retention ledge
    translate([-open_w / 2, -open_w / 2, -ledge_t - eps])
      cube([open_w, open_w, ledge_t + eps * 2]);

    // Optional snap-clip undercut relief immediately below the retention ledge
    // Uses a 45 deg top taper from clip_relief_w to open_w so the ledge prints without mid-air overhangs
    if (clip_relief_w > open_w && clip_relief_h > 0) {
      relief_h = min(clip_relief_h, cavity_depth);
      taper_h = min(relief_h, (clip_relief_w - open_w) / 2);

      if (relief_h > taper_h) {
        translate([-clip_relief_w / 2, -clip_relief_w / 2, -(ledge_t + relief_h)])
          cube([clip_relief_w, clip_relief_w, relief_h - taper_h + eps]);
      }

      hull() {
        translate([-clip_relief_w / 2, -clip_relief_w / 2, -(ledge_t + taper_h)])
          cube([clip_relief_w, clip_relief_w, eps]);
        translate([-open_w / 2, -open_w / 2, -ledge_t])
          cube([open_w, open_w, eps]);
      }
    }

    // Full internal cavity below ledge for bottom housing, center pole, and metal pins
    translate([-open_w / 2, -open_w / 2, -(ledge_t + cavity_depth)])
      cube([open_w, open_w, cavity_depth + eps]);
  }
}

// -----------------------------------------------------------------------------
// mx_switch_pin_holes(...)
// -----------------------------------------------------------------------------
// Negative-space 5-pin MX / Kailh Box PCB-mount bottom pin relief holes
// (center pole + 2 PCB alignment pegs + 2 metal contact pins) so switches with
// long/bent metal pins or 5-pin housings seat flat without bottoming out.
// Coordinate frame: Z = 0 is the top of the floor; holes extend downward (-Z)
// by depth with +eps above Z = 0.
//
// Parameters:
//   depth       = 4.0   Hole depth downward (-Z) (mm)
//   center_d    = 4.2   Center stem pole hole diameter (mm)
//   pcb_peg_d   = 1.9   5-pin PCB alignment peg hole diameter (mm)
//   metal_pin_d = 1.7   Metal contact pin hole diameter (mm)
//   eps         = 0.01  Manifold overlap epsilon (mm)
//   $fn_pinhole = 24    Cylinder resolution
module mx_switch_pin_holes(
  depth = 4.0,
  center_d = 4.2,
  pcb_peg_d = 1.9,
  metal_pin_d = 1.7,
  eps = 0.01,
  $fn_pinhole = 24
) {
  // Center stem pole
  translate([0, 0, -depth])
    cylinder(d=center_d, h=depth + eps, $fn=$fn_pinhole);

  // 5-pin PCB alignment pegs (+-5.08 mm X)
  for (sx = [-5.08, 5.08]) {
    translate([sx, 0, -depth])
      cylinder(d=pcb_peg_d, h=depth + eps, $fn=$fn_pinhole);
  }

  // Metal contact pins
  for (pt = [[-3.81, 2.54], [2.54, 5.08]]) {
    translate([pt[0], pt[1], -depth])
      cylinder(d=metal_pin_d, h=depth + eps, $fn=$fn_pinhole);
  }
}

// -----------------------------------------------------------------------------
// mx_box_stem(...)
// -----------------------------------------------------------------------------
// Positive-geometry Kailh Box-compatible keycap stem post with (+) cross cutout.
// Outer boss OD <= 5.4 mm clears the Kailh Box protective square collar across
// the full 3.6 mm downstroke.
// Coordinate frame: Z = 0 is the cap underside root; stem extends upward (+Z).
//
// Parameters:
//   stem_od          = 5.4   Outer boss diameter (mm, <= 5.4 for Box collar clearance)
//   stem_h           = 4.5   Total stem post height (mm)
//   cross_span       = 4.1   Cross (+) arm tip-to-tip span (mm)
//   stem_slit_w      = 1.32  Cross (+) arm slit width (mm, tunable ~1.30-1.35)
//   engagement_depth = 4.0   Cross (+) socket depth from stem tip (mm)
//   tip_chamfer      = 0.25  External lead-in chamfer at stem tip (mm)
//   eps              = 0.01  Manifold overlap epsilon (mm)
//   $fn_stem         = 48    Cylinder resolution for outer boss
module mx_box_stem(
  stem_od = 5.4,
  stem_h = 4.5,
  cross_span = 4.1,
  stem_slit_w = 1.32,
  engagement_depth = 4.0,
  tip_chamfer = 0.25,
  eps = 0.01,
  $fn_stem = 48
) {
  chamfer_h = (tip_chamfer > 0 && tip_chamfer < stem_h) ? tip_chamfer : 0;
  body_h = stem_h - chamfer_h;
  cut_depth = min(engagement_depth, stem_h);

  difference() {
    union() {
      // Main cylindrical stem boss
      cylinder(d=stem_od, h=body_h + (chamfer_h > 0 ? eps : 0), $fn=$fn_stem);

      // Lead-in chamfer at tip for smooth Box collar entry
      if (chamfer_h > 0) {
        translate([0, 0, body_h])
          cylinder(d1=stem_od, d2=max(cross_span, stem_od - 2 * chamfer_h), h=chamfer_h, $fn=$fn_stem);
      }
    }

    // Cross (+) stem socket cutout
    translate([0, 0, stem_h - cut_depth]) {
      translate([-cross_span / 2, -stem_slit_w / 2, 0])
        cube([cross_span, stem_slit_w, cut_depth + eps]);
      translate([-stem_slit_w / 2, -cross_span / 2, 0])
        cube([stem_slit_w, cross_span, cut_depth + eps]);
    }
  }
}

// -----------------------------------------------------------------------------
// clicker_guide_pin(...)
// -----------------------------------------------------------------------------
// Positive-geometry anti-wobble alignment peg for the keycap underside.
// Coordinate frame: Z = 0 is the pin root; pin extends upward (+Z) with a
// chamfered tip at Z = pin_h.
//
// Parameters:
//   pin_d       = 3.0   Nominal guide pin diameter (mm)
//   pin_h       = 5.5   Total guide pin height (mm, typically 5.0-6.0)
//   tip_chamfer = 0.6   45-degree tip chamfer height/inset (mm)
//   $fn_pin     = 32    Cylinder resolution
module clicker_guide_pin(
  pin_d = 3.0,
  pin_h = 5.5,
  tip_chamfer = 0.6,
  $fn_pin = 32
) {
  chamfer_h = (tip_chamfer > 0 && tip_chamfer < pin_h) ? min(tip_chamfer, pin_d / 2 - 0.2) : 0;
  shaft_h = pin_h - chamfer_h;

  union() {
    cylinder(d=pin_d, h=shaft_h + (chamfer_h > 0 ? 0.01 : 0), $fn=$fn_pin);
    if (chamfer_h > 0) {
      translate([0, 0, shaft_h])
        cylinder(d1=pin_d, d2=pin_d - 2 * chamfer_h, h=chamfer_h, $fn=$fn_pin);
    }
  }
}

// -----------------------------------------------------------------------------
// clicker_guide_bore(...)
// -----------------------------------------------------------------------------
// Negative-space blind hole cutter for the base, paired with clicker_guide_pin.
// Adds +0.35-0.40 mm diametral sliding clearance by default.
// Coordinate frame: Z = 0 is the top surface of the base boss; bore extends
// downward (-Z) by bore_depth with +eps above Z = 0.
//
// Parameters:
//   pin_d         = 3.0   Nominal guide pin diameter (mm)
//   clearance     = 0.38  Diametral sliding clearance (mm, +0.35-0.40)
//   bore_depth    = 6.5   Blind hole depth (mm, >= pin_h + bottoming margin)
//   entry_chamfer = 0.4   Top-entry flare height/inset for smooth alignment (mm)
//   eps           = 0.01  Manifold overlap epsilon (mm)
//   $fn_bore      = 32    Cylinder resolution
module clicker_guide_bore(
  pin_d = 3.0,
  clearance = 0.38,
  bore_depth = 6.5,
  entry_chamfer = 0.4,
  eps = 0.01,
  $fn_bore = 32
) {
  bore_d = pin_d + clearance;
  flare_h = (entry_chamfer > 0 && entry_chamfer < bore_depth) ? entry_chamfer : 0;

  union() {
    // Main sliding-fit blind bore
    translate([0, 0, -bore_depth])
      cylinder(d=bore_d, h=bore_depth + eps, $fn=$fn_bore);

    // Optional top-entry flare for easy pin engagement and elephant-foot relief
    if (flare_h > 0) {
      translate([0, 0, -flare_h])
        cylinder(d1=bore_d, d2=bore_d + 2 * flare_h, h=flare_h + eps, $fn=$fn_bore);
    }
  }
}

// -----------------------------------------------------------------------------
// keychain_loop(...)
// -----------------------------------------------------------------------------
// Parametric rounded keychain tab attachable to a base outline.
// Coordinate frame: Keyring hole is centered at [0, 0] in XY, extending from
// Z = 0 to Z = thickness. Set bridge_len > 0 to extend a tangent neck along -X.
//
// Parameters:
//   hole_d     = 4.0   Keyring through-hole diameter (mm)
//   wall       = 2.5   Radial wall thickness around hole (mm)
//   thickness  = 4.0   Tab height in Z (mm)
//   bridge_len = 0.0   Optional neck extension toward base along -X (mm)
//   eps        = 0.01  Manifold overlap epsilon (mm)
//   $fn_loop   = 48    Cylinder resolution
module keychain_loop(
  hole_d = 4.0,
  wall = 2.5,
  thickness = 4.0,
  bridge_len = 0.0,
  eps = 0.01,
  $fn_loop = 48
) {
  outer_d = hole_d + 2 * wall;

  difference() {
    if (bridge_len > 0) {
      hull() {
        cylinder(d=outer_d, h=thickness, $fn=$fn_loop);
        translate([-bridge_len, -outer_d / 2, 0])
          cube([eps, outer_d, thickness]);
      }
    } else {
      cylinder(d=outer_d, h=thickness, $fn=$fn_loop);
    }

    // Keyring through-hole
    translate([0, 0, -eps])
      cylinder(d=hole_d, h=thickness + eps * 2, $fn=$fn_loop);
  }
}
