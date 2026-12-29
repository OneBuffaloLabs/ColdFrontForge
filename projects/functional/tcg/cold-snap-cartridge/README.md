# Cold Snap Cartridge

![Status](https://img.shields.io/badge/Status-Draft-yellow)
![Lifecycle](https://img.shields.io/badge/Lifecycle-Stage_1-yellow)

> **Release Status:** Stage 1 (Draft) — CAD complete, pending first test print.

A retro handheld cartridge-inspired magnetic display frame line with two sizes: **Base** (35pt toploaders) and **Pro** (PSA & TAG graded slabs). Both feature a two-piece clamshell design, **3 faceplate pill variants**, and 8× 5×2 mm neodymium magnets using Cold Snap Tag™ 3-rib crush sockets for firm press-fit retention.

<!-- markdownlint-disable MD033 -->
<p align="center">
    <img src="assets/media/renders/hero.png" alt="Cold Snap Cartridge Hero" width="600">
</p>
<!-- markdownlint-enable MD033 -->

## 📥 Download & Print Profiles

Pre-sliced `.3mf` slicer profiles live in [`profiles/`](./profiles/), while individual `.stl` meshes are built locally into `models/` via `make` (gitignored):

- **Base Blank Slicer Profile:** [`profiles/cold-snap-cartridge.3mf`](profiles/cold-snap-cartridge.3mf) — Creality K2 SE (`0.4 mm`), Plate 1 (`cold-snap-cartridge-bottom.stl` + `cold-snap-cartridge-top-blank.stl`).

### Base — 35pt Toploader (`models/base/`, 89.0 × 131.0 mm)

- **Bottom Housing:** `models/base/cold-snap-cartridge-bottom.stl` — Rear shell (`9.0 mm`) with `76.5 × 102.0 mm` toploader cavity.
- **Top Faceplate (`CARD ROM`):** `models/base/cold-snap-cartridge-top-card-rom.stl` — Classic retro embossed pill.
- **Top Faceplate (`COLD SNAP`):** `models/base/cold-snap-cartridge-top-cold-snap.stl` — Cold Snap™ branded embossed pill.
- **Top Faceplate (Blank):** `models/base/cold-snap-cartridge-top-blank.stl` — Smooth empty recessed pill for custom labels/stickers.

### Pro — PSA & TAG Graded Slab (`models/pro/`, 93.0 × 168.0 mm)

- **Bottom Housing:** `models/pro/cold-snap-cartridge-pro-bottom.stl` — Rear shell (`10.7 mm`) with `81.5 × 137.5 × 7.7 mm` universal PSA/TAG slab bay.
- **Top Faceplate (`SLAB ROM`):** `models/pro/cold-snap-cartridge-pro-top-slab-rom.stl` — Classic retro embossed pill.
- **Top Faceplate (`COLD SNAP`):** `models/pro/cold-snap-cartridge-pro-top-cold-snap.stl` — Cold Snap™ branded embossed pill.
- **Top Faceplate (Blank):** `models/pro/cold-snap-cartridge-pro-top-blank.stl` — Smooth empty recessed pill for custom labels/stickers.

## 🖨️ Recommended Print Settings

### Structural Settings (Single Color)

- **Primary Material:** PLA / PLA+ (any color)
- **Layer Height:**
  - **Bottom / Back Housing:** `0.20 mm` (all flat/vertical walls; `0.24 mm` also works for quick fit checks)
  - **Top / Front Faceplate:** `0.16 mm` per-object override (or variable/adaptive layer height for `Z = 3.0–5.5 mm`) for a smooth oval pill cove, window bevel, and side rails
- **Wall Generator:** **Arachne** (recommended even for the blank version so the 3 triangular magnet crush ribs, narrow grip-groove lands, and `5.2 mm` embossed text print cleanly)
- **Wall Loops:** 3 walls
- **Top / Bottom Shells:** 5 top, 4 bottom
- **Infill:** 15% Gyroid
- **Elephant's Foot Compensation:** `0.15 mm` (`1` layer) — prevents first-layer squish from pinching the top faceplate's downward-opening magnet crush sockets
- **Supports:** None required (the blind `5.30 mm` magnet socket roofs at `Z = 2.0 mm` bridge cleanly)
- **Brim:** None required on clean PEI; let the plate cool before removing parts so mating faces stay flat
- **Ironing *(Optional, off by default)*:** Leave off for prototypes. If testing ironing, enable it **only on the top faceplate** (the visible back face sits on the PEI bed and upward rear surfaces are hidden/mating). Use **All top surfaces** to smooth the blank pill floor (`Z = 3.0 mm`), grip-groove floors (`Z = 4.0 mm`), and bezel (`Z = 5.5 mm`), or **Topmost surface** for the main bezel only.
- **Multi-Color Text *(Optional)*:** Paint embossed pill lettering directly in the slicer rather than using a Z-height color swap at `Z = 3.0 mm`, since the pill cove and bevels also rise past `Z = 3.0 mm`.

## 🔩 Hardware Required

- **8× 5×2 mm Neodymium Disc Magnets per frame** (4 in bottom housing, 4 in top faceplate; N35 or N52)
- *(Optional)* Small drop of CA / super glue if your printer tolerances run loose

## 🛠️ Customizing with OpenSCAD

Shared geometry lives in [`src/cartridge_core.scad`](src/cartridge_core.scad), with per-size configs in [`src/cold-snap-cartridge.scad`](src/cold-snap-cartridge.scad) (Base) and [`src/cold-snap-cartridge-pro.scad`](src/cold-snap-cartridge-pro.scad) (Pro).

**Key Variables:**

- `part_to_render` — `"both"`, `"bottom"`, `"top"`, or `"assembled"`
- `pill_variant` — Base: `"card-rom"`, `"cold-snap"`, `"blank"` | Pro: `"slab-rom"`, `"cold-snap"`, `"blank"`
- `mag_outer_d` — Crush socket outer relief diameter (Default: `5.30 mm`)
- `mag_tip_d` — 3-rib inscribed grip diameter (Default: `4.85 mm`)
- `mag_depth` — Magnet bore depth (Default: `2.00 mm`)

### Automated Builds with Make

```bash
# Build all Base + Pro STLs (8 total)
make all

# Build a single tier
make base
make pro

# Build individual parts
make base-top-card-rom
make pro-top-slab-rom

# Clean generated meshes
make clean
```

## 🧩 Assembly Instructions

1. Double-check magnet polarity between mating corner pairs before pressing them in.
2. Press all 4× 5×2 mm magnets flush into the bottom housing crush sockets (add a tiny drop of super glue if needed).
3. Press the 4 matching 5×2 mm magnets flush into the top faceplate mating face with opposing polarity so the halves snap together cleanly.
4. Drop a standard 35pt toploader (Base) or PSA/TAG graded slab (Pro) into the bottom pocket and snap the top faceplate closed.

---

_Part of the [Cold Front Forge](https://github.com/OneBuffaloLabs/ColdFrontForge) open-source collection. Licensed under CC BY-NC-SA 4.0._

_Looking for finished physical prints or custom colors? Visit our shop: [coldfrontforge.etsy.com](https://coldfrontforge.etsy.com)_
