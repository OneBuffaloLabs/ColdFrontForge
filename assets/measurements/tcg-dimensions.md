# TCG Supply & Card Dimensions Reference

Physical dimensions measured with a digital caliper. Use these numbers as a baseline when modeling slots, trays, bins, and display stands.

> **Note on Fit & Tolerance:** These numbers represent the raw item size. Always add **1.0 mm to 1.5 mm of extra wiggle room (clearance)** to your design so items slide in and out smoothly without jamming, especially across different filament types and print settings.

---

## Measurement Table

| Item / Supply             | Width (X) | Height (Y) | Thickness (Z) | Recommended Extra Room | Practical Notes                                                                |
| :------------------------ | :-------- | :--------- | :------------ | :--------------------- | :----------------------------------------------------------------------------- |
| **Penny Sleeves**         | 67.0 mm   | 92.0 mm    | Variable      | +1.5 mm to +2.0 mm     | Soft plastic bunches up at the edges; add finger cutouts to pull easily.       |
| **Top Loaders (35pt)**    | 76.0 mm   | 101.0 mm   | ~2.0 mm       | +1.0 mm to +1.5 mm     | Card sits recessed inside with **9.0 mm of open clearance** above it.          |
| **Semi-Rigid Holders**    | 85.0 mm   | 122.0 mm   | ~1.5 mm       | +1.2 mm to +1.5 mm     | Flexible grading submission holders (Cardboard Gold / Ultra PRO).              |
| **Magnetic One-Touch**    | 44.0 mm   | 110.0 mm   | ~8.0 mm       | +0.8 mm to +1.2 mm     | Standard 35pt magnetic case. Thicker point sizes (55pt–130pt) need wider bays. |
| **TAG Graded Slab**       | 80.0 mm   | 134.0 mm   | ~6.5 mm       | +1.0 mm to +1.5 mm     | Same width as PSA, but 2.0 mm shorter in height. Has beveled edges.            |
| **PSA Graded Slab**       | 80.0 mm   | 136.0 mm   | ~6.5 mm       | +1.0 mm to +1.5 mm     | Taller than TAG. Use this height as your default for universal slab slots.     |
| **Cardboard Box Divider** | Variable  | Variable   | ~5.0 mm       | +0.5 mm to +1.0 mm     | Standard cardboard wall/divider thickness for multi-row storage boxes.         |

---

## Sealed Booster Pack Reference (Foil Wrappers)

Dimensions measured across outer foil wrappers including top/bottom heat seals and the rear fold seam. Internal bay depths reflect loose, uncompressed stacks of 15 packs where trapped air expands the stack depth.

| Item / Supply                 | Width (X) | Height (Y)  | Single Pack (Z) | 15-Pack Loose Depth | Recommended Bay Clearance | Practical Notes                                                  |
| :---------------------------- | :-------- | :---------- | :-------------- | :------------------ | :------------------------ | :--------------------------------------------------------------- |
| **Pokémon Booster Pack**       | 67.0 mm   | 120.0 mm    | ~4.0 mm         | ~70.0 mm            | 72.0 × 72.0 × 124.0 mm    | Standard 10+1 card foil pack; top crimp features hang-hole slit. |
| **Yu-Gi-Oh! Booster Pack**     | 63.5 mm   | 116.0 mm    | ~3.2 mm         | ~60.0 mm            | 68.0 × 65.0 × 120.0 mm    | Japanese small size (59×86mm cards); compact overall footprint.  |
| **Disney Lorcana Pack**       | 67.5 mm   | 121.0 mm    | ~4.4 mm         | ~74.0 mm            | 72.0 × 76.0 × 124.0 mm    | 12 cards per pack; thickest standard modern pack profile.        |
| **Universal 15-Pack Bay**     | —         | —           | —               | —                   | **72.0 × 74.0 × 124.0 mm**| Sized to clear Pokémon, MTG, Lorcana, and Yu-Gi-Oh! in one design|

---

## Toploader Internal Card Stance

- **Card Top Lip Offset:** **9.0 mm**
- When a standard card sits fully seated at the bottom of a 101.0 mm toploader, there is **9.0 mm of empty space** between the top edge of the card and the top opening of the toploader.
- Use this 9.0 mm delta when designing retaining lips, display bezels, or viewing windows so the frame covers only the empty plastic rather than the card artwork.

---

## Multi-Row Card Storage Box Specs

Reference specs for modular inserts, drop-in dividers, and row spacers designed for standard multi-row corrugated cardboard storage boxes:

- **Divider Wall Thickness:** **5.0 mm** (fluted cardboard row partitions)
- **Design Consideration:** For slip-over channel clips, row index tabs, or custom dividing walls, set internal slot widths to **5.5 mm – 6.0 mm** to easily straddle the corrugated partition without crushing the cardboard.

---

## Universal Graded Slab Dimensions (Fits Both PSA & TAG)

Both PSA and TAG slabs share the same 80.0 mm width and ~6.5 mm thickness. Because TAG is 2.0 mm shorter than PSA, you can design a single universal slot that fits both:

- **Slot Width:** 81.5 mm (80.0 mm slab + 1.5 mm wiggle room)
- **Slot Height Clearance:** 136.0 mm (clears the taller PSA slab)
- **Slot Thickness:** 7.7 mm (6.5 mm slab + 1.2 mm wiggle room)

---

## Cold Snap Slab Reference (Magnetic 35pt Toploader Enclosure)

Parametric dimensions for the two-piece magnetic enclosure (`commercial/tcg/cold-snap-slab/src/cold-snap-slab.scad`) engineered to hold a standard 35pt rigid toploader with a swappable magnetic Cold Snap Tag™ header. Matches the universal slab footprint so it fits standard PSA/TAG display stands and slots.

| Feature / Cavity | Width (X) | Height (Y) | Depth / Thickness (Z) | Notes |
| :--------------- | :-------- | :--------- | :-------------------- | :---- |
| **Outer Slab Profile** | 81.5 mm | 136.0 mm | 7.6 mm (3.8 mm / plate) | 3.5 mm corner radius; matches `UNIVERSAL_SLAB_SLOT`. |
| **35pt Toploader Raw** | 76.2 mm | 101.6 mm | 2.0 mm | Standard 3.0" × 4.0" rigid toploader. |
| **Toploader Pocket** | 76.5 mm | 102.0 mm | 2.15 mm | Snug fit (+0.30 W / +0.40 H / +0.15 T clearance), 8.5 mm bottom offset. |
| **Viewing Window** | 62.5 mm | 89.0 mm | Through (3.8 mm) | 2.0 mm corner radius; 2.8 mm bottom pad above pocket floor (`Y = 11.3 mm`). |
| **Trading Card (Ref)** | 63.5 mm | 88.9 mm | — | Standard TCG card (2.5" × 3.5"); window frames card edges cleanly. |
| **Back Logo Cutout** | 52.0 mm | Auto | Through (3.8 mm) | Centered in toploader pocket (`Y = 59.5 mm`) on `back_plate` (`logo` style). |

**Magnet & Header Layout (`5.0 × 2.0 mm` Neodymium Discs, 12× total):**

- **Corner Frame Magnets (8× total, 4 per plate):** 5.0 mm X-margin from left/right edges; bottom centers at `Y = 4.25 mm`, top centers at `Y = 131.0 mm` (`slab_h - 5.0 mm`), 2.0 mm socket depth.
- **Swappable Tag Header Seat (2× in front plate, 2× in tag):** Flush face centered at `Y = 121.5 mm` with **36.0 mm** center-to-center spacing (`TAG_MAG_SPACING`), 2.0 mm socket depth.
- **Socket Geometry:** Delegated to `tag_magnet_socket_cutter` in `cold-snap-tag-core.scad` (supports `smooth` 5.10 mm bore or `crush_rib` 5.30 mm outer / 4.85 mm rib grip).

---

## OpenSCAD Reference Variables

Ready to copy into any `.scad` script:

```openscad
// ==========================================
// TCG RAW REFERENCE MEASUREMENTS (mm)
// ==========================================
PENNY_SLEEVE_DIM          = [67.0, 92.0];
TOPLOADER_35PT_DIM        = [76.0, 101.0, 2.0];
SEMI_RIGID_DIM            = [85.0, 122.0, 1.5];
MAGNETIC_HOLDER_DIM       = [44.0, 110.0, 8.0];

// Toploader Internal Offsets
TOPLOADER_CARD_HEADROOM   = 9.0; // Space between top of seated card and opening

// Storage Box Specs (Monster / BCW Multi-Row)
BOX_DIVIDER_THICKNESS     = 5.0; // Standard corrugated row partition

// Graded Slabs
SLAB_PSA_DIM              = [80.0, 136.0, 6.5];
SLAB_TAG_DIM              = [80.0, 134.0, 6.5];

// Pre-calculated Universal Slot (Includes 1.2mm-1.5mm clearance for PSA & TAG)
UNIVERSAL_SLAB_SLOT       = [81.5, 136.0, 7.7];

// ==========================================
// SEALED BOOSTER PACKS (mm)
// ==========================================
BOOSTER_POKEMON_RAW       = [67.0, 120.0, 4.0];
BOOSTER_YUGIOH_RAW        = [63.5, 116.0, 3.2];
BOOSTER_LORCANA_RAW       = [67.5, 121.0, 4.4];

// Stack Depth Clearances (15 Packs Loose/Staged)
STACK_DEPTH_POKEMON_15    = 70.0;
STACK_DEPTH_YUGIOH_15     = 60.0;
STACK_DEPTH_LORCANA_15    = 74.0;

// Universal 15-Pack Dispenser Cavity (Clears all modern standard TCGs)
UNIVERSAL_15PACK_CAVITY   = [72.0, 74.0, 124.0];

// Cold Snap Rx (Pill Bottle Dispenser Specs)
RX_CAVITY_DIM             = [74.0, 74.0, 125.0];
RX_BODY_OUTER             = [82.0, 82.0, 128.0];
RX_NECK_OUTER             = [78.0, 78.0, 18.0];
RX_CAP_OUTER              = [86.0, 86.0, 21.5];
RX_CAP_CLEARANCE          = 0.25;
RX_LABEL_EXTENDED         = [68.0, 42.0, 2.2];
RX_LABEL_STANDARD         = [68.0, 22.0, 2.2];
RX_LABEL_MAG_SPACING      = 36.0;

// Cold Snap Slab (Magnetic 35pt Toploader Enclosure Specs)
SLAB_OUTER_DIM            = [81.5, 136.0, 7.6];
SLAB_PLATE_THICKNESS      = 3.8;
SLAB_CORNER_RADIUS        = 3.5;
SLAB_TL_RAW_DIM           = [76.2, 101.6, 2.0];
SLAB_TL_POCKET_DIM        = [76.5, 102.0, 2.15];
SLAB_TL_OFFSET_BOTTOM     = 8.5;
SLAB_WINDOW_DIM           = [62.5, 89.0];
SLAB_WINDOW_CORNER_R      = 2.0;
SLAB_WINDOW_BOTTOM_PAD    = 2.8;
SLAB_LOGO_WIDTH           = 52.0;
SLAB_MAG_MARGIN_X         = 5.0;
SLAB_MAG_BOTTOM_Y         = 4.25;
SLAB_MAG_TOP_Y            = 131.0;
SLAB_TAG_CENTER_Y         = 121.5;
SLAB_TAG_MAG_SPACING      = 36.0;

// Backward-compatible Script aliases
SCRIPT_CAVITY_DIM         = RX_CAVITY_DIM;
SCRIPT_BODY_OUTER         = RX_BODY_OUTER;
SCRIPT_NECK_OUTER         = RX_NECK_OUTER;
SCRIPT_CAP_OUTER          = RX_CAP_OUTER;
SCRIPT_CAP_CLEARANCE      = RX_CAP_CLEARANCE;
SCRIPT_LABEL_EXTENDED     = RX_LABEL_EXTENDED;
SCRIPT_LABEL_STANDARD     = RX_LABEL_STANDARD;
SCRIPT_LABEL_MAG_SPACING  = RX_LABEL_MAG_SPACING;

// Standard wiggle room to add to raw measurements
DEFAULT_CLEARANCE         = 1.2;
```