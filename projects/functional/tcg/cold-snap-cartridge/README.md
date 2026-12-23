# Cold Snap Cartridge

![Status](https://img.shields.io/badge/Status-Draft-yellow)
![Lifecycle](https://img.shields.io/badge/Lifecycle-Stage_1-yellow)

> **Release Status:** Stage 1 (Draft) — CAD complete, pending first test print.

A retro handheld cartridge-inspired magnetic display frame sized for standard 35pt toploaders. Two-piece clamshell design with **3 faceplate pill variants** (`CARD ROM`, `COLD SNAP`, and blank) and 8× 5×2 mm neodymium magnets using Cold Snap Tag™ 3-rib crush sockets for firm press-fit retention.

<!-- markdownlint-disable MD033 -->
<p align="center">
    <img src="assets/media/renders/hero.png" alt="Cold Snap Cartridge Hero" width="600">
</p>
<!-- markdownlint-enable MD033 -->

## 📥 Download & Print Profiles

Pre-sliced `.3mf` slicer profiles belong in [`profiles/`](./profiles/), while individual `.stl` meshes are built locally into `models/` via `make` (gitignored):

- **Bottom Housing:** `models/cold-snap-cartridge-bottom.stl` — Rear shell with toploader cavity and lower connector recess.
- **Top Faceplate (`CARD ROM`):** `models/cold-snap-cartridge-top-card-rom.stl` — Classic retro embossed pill.
- **Top Faceplate (`COLD SNAP`):** `models/cold-snap-cartridge-top-cold-snap.stl` — Cold Snap™ branded embossed pill.
- **Top Faceplate (Blank):** `models/cold-snap-cartridge-top-blank.stl` — Smooth empty recessed pill for custom labels/stickers.

## 🖨️ Recommended Print Settings

### Structural Settings (Single Color)

- **Primary Material:** PLA+ (any color)
- **Layer Height:** 0.16 mm–0.20 mm (0.16 mm recommended for smooth oval pill cove)
- **Wall Loops:** 3 walls
- **Top / Bottom Shells:** 5 top, 4 bottom
- **Infill:** 15% Gyroid
- **Supports:** None required
- **Brim:** None required on clean PEI

## 🔩 Hardware Required

- **8× 5×2 mm Neodymium Disc Magnets** (4 in bottom housing, 4 in top faceplate; N35 or N52)
- *(Optional)* Small drop of CA / super glue if your printer tolerances run loose

## 🛠️ Customizing with OpenSCAD

Adjust dimensions, magnet fit, or pill geometry in [`src/cold-snap-cartridge.scad`](src/cold-snap-cartridge.scad).

**Key Variables:**

- `part_to_render` — `"both"`, `"bottom"`, `"top"`, or `"assembled"`
- `pill_text` — Recessed oval pill text (Default: `"CARD ROM"`, or set to `"COLD SNAP"` / `""` for blank)
- `mag_outer_d` — Crush socket outer relief diameter (Default: `5.30 mm`)
- `mag_tip_d` — 3-rib inscribed grip diameter (Default: `4.85 mm`)
- `mag_depth` — Magnet bore depth (Default: `2.00 mm`)
- `pocket_w` / `pocket_h` — 35pt toploader cavity size (Default: `80.0 × 105.0 mm`)

### Automated Builds with Make

```bash
# Build all STLs (bottom + all 3 top faceplate variants)
make all

# Build individual parts
make bottom
make top-card-rom
make top-cold-snap
make top-blank

# Clean generated meshes
make clean
```

## 🧩 Assembly Instructions

1. Double-check magnet polarity between mating corner pairs before pressing them in.
2. Press all 4× 5×2 mm magnets flush into the bottom housing crush sockets (add a tiny drop of super glue if needed).
3. Press the 4 matching 5×2 mm magnets flush into the top faceplate mating face with opposing polarity so the halves snap together cleanly.
4. Drop a standard 35pt toploader into the bottom pocket and snap the top faceplate closed.

---

_Part of the [Cold Front Forge](https://github.com/OneBuffaloLabs/ColdFrontForge) open-source collection. Licensed under CC BY-NC-SA 4.0._

_Looking for finished physical prints or custom colors? Visit our shop: [coldfrontforge.etsy.com](https://coldfrontforge.etsy.com)_
