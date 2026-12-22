# Charging Wing Clicker / Charging Wing Keychain Clicker

![Status](https://img.shields.io/badge/Status-Released-green)
![Lifecycle](https://img.shields.io/badge/Lifecycle-Stage_4-green)

> **Release Status:** Stage 4 (Released) — Verified & ready for community printing.

A 2-part multicolor mechanical switch fidget & keychain clicker adapted from the shared Charging Wing SVG artwork (`projects/helpers/assets/charging-wing/`). Features a flush 3-color cap (white, orange, green) and a base (standard or keychain variant) that houses a standard mechanical keyboard switch.

<!-- markdownlint-disable MD033 -->
<p align="center">
    <img src="assets/media/photos/front-1.webp" alt="Charging Wing Fidget Clicker Hero" width="600">
</p>
<!-- markdownlint-enable MD033 -->

## 📥 Download & Print Profiles

Pre-sliced `.3mf` slicer profiles are tracked in [`profiles/`](./profiles/), while individual `.stl` meshes are built locally into `models/v1/` via `make` (gitignored):

- **Cap (3-Color Flush):**
  - `models/v1/charging-wing-clicker-cap-white.stl` — White cap body with recessed switch pocket and Box-compatible stem
  - `models/v1/charging-wing-clicker-cap-orange.stl` — Flush orange wing inlay (`0.8 mm`)
  - `models/v1/charging-wing-clicker-cap-green.stl` — Flush green celery inlay (`0.8 mm`)
- **Base Variants:**
  - `models/v1/charging-wing-clicker-base.stl` — Desk fidget base (no keychain)
  - `models/v1/charging-wing-clicker-base-keychain.stl` — Keychain base (`4.0 mm` keyring tab)

### Community Downloads

- [MakerWorld](https://makerworld.com/en/models/3886286-charging-wing-fidget-clicker)
- [Printables](https://www.printables.com/model/1971280-charging-wing-fidget-clicker)
- [Creality Cloud](https://www.crealitycloud.com/model-detail/charging-wing-fidget-clicker)

## 🖨️ Recommended Print Settings

### Structural Settings (All Variants)

- **Primary Material:** PLA / PLA+
- **Wall Generator:** Arachne
- **Layer Height:** `0.20 mm` (4 solid flush color layers at `0.8 mm` inlay depth)
- **Wall Loops:** `3`
- **Top / Bottom Shells:** `5` top, `4` bottom
- **Infill:** `15%–20%` Gyroid
- **Supports:** None required
- **Brim:** None required on clean PEI
- **Fuzzy Skin *(Optional for Base)*:** `Contour` mode, `0.25 mm` point distance, `0.12 mm` thickness (first layer unchecked) — hides vertical wall layer lines while keeping the inner shroud wall and switch socket smooth

### Multi-Color Print Profiles (CFS / AMS)

- **Orientation:** Print the cap **face-down** (`Z = 0` on the bed — STLs are already exported face-down; do not flip) and the base upright.
- **Multi-Part Import:** Load `cap-white`, `cap-orange`, and `cap-green` together, click **Yes** when prompted to load as a single object with multiple parts, and assign White, Orange, and Green filaments.
- **Prime Tower:** Enabled (Width: `35 mm`, Brim: `5 mm`)
- **Sparse Layers:** Enable "No sparse layers (beta)" to reduce prime tower waste on single-color layers
- **Top Surface Pattern:** `Monotonic` or `Monotonic Line`

## 🔩 Hardware Required

- **1× Mechanical Keyboard Switch** — Standard 3-pin or 5-pin MX-style mechanical switch (snap-in fit; blind 5-pin relief holes in the base floor accommodate center poles and contact pins).
- **1× Keyring / Lanyard** *(optional, for `charging-wing-clicker-base-keychain.stl`)*.

## 🛠️ Customizing with OpenSCAD

Because this design is parametric, you can easily adjust dimensions or tolerances using `src/charging-wing-clicker.scad`.

**Key Variables:**

- `render_mode` — `"all"`, `"exploded"`, `"cap"`, `"cap_white"`, `"cap_orange"`, `"cap_green"`, `"base"`, or `"base_keychain"`
- `enable_keychain` — Toggle keychain tab on `"base"`, `"all"`, and `"exploded"` (`false` by default)
- `target_height` — Artwork height (`50.0 mm` default)
- `stem_slit_w` — Cross (`+`) stem slit width (`1.32 mm` default)

### Automated Builds with Make

```bash
# Build all component STLs into models/v1/
make charging-wing-clicker

# Build all clicker projects
make clickers

# Build an individual part
make -C projects/decor/clickers/charging-wing-clicker base_keychain

# Clean generated meshes
make -C projects/decor/clickers/charging-wing-clicker clean
```

## 🧩 Assembly Instructions

1. Allow all printed parts to cool completely on the build plate before removing.
2. Press the mechanical switch straight down into the base socket until the side clips snap under the retention ledge.
3. Align the top cap over the switch stem and press straight down until seated.

---

_Part of the [Cold Front Forge](https://github.com/OneBuffaloLabs/ColdFrontForge) open-source collection. Licensed under CC BY-NC-SA 4.0._

_Looking for finished physical prints or custom colors? Visit our shop: [coldfrontforge.etsy.com](https://coldfrontforge.etsy.com)_
