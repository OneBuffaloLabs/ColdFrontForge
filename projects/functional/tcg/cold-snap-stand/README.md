# Cold Snap Stand

![Status](https://img.shields.io/badge/Status-Draft-yellow)
![Lifecycle](https://img.shields.io/badge/Lifecycle-Stage_1-yellow)

> **Release Status:** Stage 1 (Draft) — CAD complete, pending first test print.

A low-profile, minimalist U-shaped card display stand available in 3 sizes: **Toploader** (35pt), **Slab** (PSA, TAG, and Cold Snap Slab), and **Cartridge** (Cold Snap Cartridge Base & Pro). Features a tilted closed-end slot and tapered rear wedge feet for tip-resistant shelf display with minimal filament.

<!-- markdownlint-disable MD033 -->
<p align="center">
    <img src="assets/media/renders/hero.png" alt="Cold Snap Stand Hero" width="600">
</p>
<!-- markdownlint-enable MD033 -->

## 📥 Download & Print Profiles

Pre-sliced `.3mf` slicer profiles belong in [`profiles/`](./profiles/), while individual `.stl` meshes are built locally into `models/` via `make` (gitignored):

- **Toploader:** `models/cold-snap-stand-toploader.stl` — Fits standard 35pt toploaders (`88.6 × 43.2 × 12.7 mm`, `10°` lean).
- **Slab:** `models/cold-snap-stand-slab.stl` — Fits PSA, TAG, and **Cold Snap Slab** (`91.0 × 46.4 × 13.0 mm`, `5°` lean).
- **Cartridge:** `models/cold-snap-stand-cartridge.stl` — Fits **Cold Snap Cartridge Base & Pro** (`103.0 × 55.6 × 13.0 mm`, `5°` lean).

## 🖨️ Recommended Print Settings

### Structural Settings

- **Primary Material:** PLA+ (any color)
- **Layer Height:** 0.20 mm
- **Wall Loops:** 3 walls
- **Top / Bottom Shells:** 5 top, 4 bottom
- **Infill:** 15% Gyroid
- **Supports:** None required
- **Brim:** None required on clean PEI

## 🔩 Hardware Required

_100% 3D Printed - No extra hardware needed!_

## 🛠️ Customizing with OpenSCAD

Adjust slot widths, lean angles, or foot depths in [`src/cold-snap-stand.scad`](src/cold-snap-stand.scad).

**Key Variables:**

- `variant` — `"toploader"`, `"slab"`, `"cartridge"`, or `"all"`
- `SPEC_TOPLOADER` / `SPEC_SLAB` / `SPEC_CARTRIDGE` — Full parametric dimension tables

### Automated Builds with Make

```bash
# Build all 3 stand STLs
make all

# Build an individual variant
make toploader
make slab
make cartridge

# Clean generated meshes
make clean
```

## 🧩 Assembly Instructions

_Single-piece print — no assembly required! Drop your card, slab, or cartridge directly into the slot._

---

_Part of the [Cold Front Forge](https://github.com/OneBuffaloLabs/ColdFrontForge) open-source collection. Licensed under CC BY-NC-SA 4.0._

_Looking for finished physical prints or custom colors? Visit our shop: [coldfrontforge.etsy.com](https://coldfrontforge.etsy.com)_
