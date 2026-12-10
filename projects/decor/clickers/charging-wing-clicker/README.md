# Charging Wing Clicker

A 2-part multicolor Kailh Box Jade fidget & keychain clicker adapted from the shared Charging Wing SVG artwork (`projects/helpers/assets/charging-wing/`).

## Overview
- **Top Cap (`cap_white`, `cap_orange`, `cap_green`):** Single-piece multicolor print (white backing + raised orange wing and green celery relief, no press-fit pockets or glue wells). Exportable as separate aligned color bodies for AMS/MMU painting or printed with manual filament swaps.
- **Bottom Base (`base`):** Houses a snap-in 14.0 × 14.0 mm Kailh Box Jade switch socket (`1.5 mm` retention ledge, `9.0 mm` pin cavity), optional anti-wobble guide bore, and optional keychain loop using `projects/helpers/clicker/mx_clicker.scad`.
- **Shared Assets:** Imports `wing_body.svg` and `celery_streak.svg` directly from `projects/helpers/assets/charging-wing/` without duplicating files.

## Build
```bash
make charging-wing-clicker
```
Exports STLs to `models/v1/`.
