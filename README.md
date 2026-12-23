# Cold Front Forge

**[Shop Physical Prints on Etsy](https://coldfrontforge.etsy.com/)** | **[One Buffalo Labs](https://onebuffalolabs.com)**

<!-- markdownlint-disable MD033 -->
<p align="center">
  <img src="assets/banner/cff-banner-1200x300.webp" alt="Cold Front Forge Banner">
</p>
<!-- markdownlint-enable MD033 -->

Welcome to **Cold Front Forge**, the open-source additive manufacturing and 3D modeling workshop of **[One Buffalo Labs](https://onebuffalolabs.com)**.

Forget the promise of "consistent" updates—my output here is a lot like a real weather system off Lake Erie: incredibly bursty and highly unpredictable. I might drop a flurry of five new designs in a single weekend, and then go completely quiet for a month or two while my focus shifts back to software projects like [FilaMeter](https://filameter.com/).

This repository is strictly a passion project area. It's the central hub for custom trophies, TCG sorting & storage tools, home gym accessories, Creality K2 SE mods, and functional 3D meshes churning out of our Buffalo workshop.

---

## 🛠️ Developer Setup & Dependencies

This repository uses submodules to vendor shared parametric CAD dependencies (such as **BOSL2** under `lib/BOSL2`) for cross-platform OpenSCAD builds across Windows, Linux, and macOS.

### Cloning with Submodules

To clone the workshop with all required dependencies initialized in one command:

```bash
git clone --recurse-submodules <repo-url>
```

### Post-Clone Setup

If you cloned the repository normally (or if `lib/BOSL2` is empty), initialize and pull the dependencies by running:

```bash
git submodule update --init --recursive
```

### Compiling Models

This repository uses GNU Make for parallelized, incremental STL generation:

```bash
# Display full target list and shortcuts
make help

# Build all project STLs across the workshop (parallelized across CPU cores)
make all -j

# Build an entire category
make slasher-spheres   # or 'make snapfit-logos', 'make tcg', 'make printer-mods', 'make contests'

# Build a specific project
make billy             # or 'make ghostface', 'make jason', 'make bills', 'make caddy', etc.

# Clean generated artifacts
make clean

# Validate OpenSCAD syntax and hard warnings across all CAD models
make lint

# View project lifecycle status dashboard
make status

# Update a project's lifecycle stage (1=Draft, 2=Testing, 3=Validation, 4=Released, 5=Archived)
make set-status project=billy stage=4

# Convert project photos to resized WebP via TinyPNG (optional, post-listing wrap-up)
make optimize-media project=billy
```

### Optional: Media Optimization (TinyPNG)

To run `make optimize-media` (converts `.jpg`/`.png` project photos to resized `.webp` via `scripts/optimize_media.py`):

```bash
pip install tinify
```

Then set `TINIFY_API_KEY` in your shell environment or a local `.env` file at the repo root (`.env` is gitignored).

---

## 📊 Project Matrix

_Managed via `make status` and `make set-status` (`scripts/repo_status.py`)._

| Project | Status | Stage | Platform / Target | Primary Material |
| :--- | :--- | :--- | :--- | :--- |
| [Billy the Puppet Sphere](projects/decor/slasher-spheres/billy-ball) | ![Status](https://img.shields.io/badge/Status-Released-green) | Stage 4 | Universal FDM | PLA+ |
| [Ghostface Sphere](projects/decor/slasher-spheres/ghostface-ball) | ![Status](https://img.shields.io/badge/Status-Released-green) | Stage 4 | Universal FDM | PLA+ |
| [Jason Voorhees Sphere](projects/decor/slasher-spheres/jason-ball) | ![Status](https://img.shields.io/badge/Status-Released-green) | Stage 4 | Universal FDM | PLA+ |
| [Snap-Fit Buffalo Bills Emblem](projects/decor/snapfit-logos/bills) | ![Status](https://img.shields.io/badge/Status-Released-green) | Stage 4 | Universal FDM | PLA+ |
| [Charging Wing Magnet](projects/decor/magnets/charging-wing-magnet) | ![Status](https://img.shields.io/badge/Status-Released-green) | Stage 4 | Universal FDM | PLA+ |
| [Charging Wing Fidget Clicker](projects/decor/clickers/charging-wing-clicker) | ![Status](https://img.shields.io/badge/Status-Released-green) | Stage 4 | Universal FDM | PLA+ |
| [K2 SE Tool Kit Holder](projects/functional/printer-mods/k2-se-tool-holder) | ![Status](https://img.shields.io/badge/Status-Released-green) | Stage 4 | Creality K2 SE / K1 SE Enclosure | PETG / PLA+ |
| [SnapNote 3x3 Stencil System](projects/functional/snapnote) | ![Status](https://img.shields.io/badge/Status-Draft-yellow) | Stage 1 | Universal FDM | PLA+ |
| [Cold Snap Desk Caddy](projects/functional/tcg/cold-snap-desk-caddy) | ![Status](https://img.shields.io/badge/Status-Released-green) | Stage 4 | Universal FDM (180mm+ / 256mm+ XL) | PLA+ |
| [Cold Snap Sorter](projects/functional/tcg/cold-snap-sorter) | ![Status](https://img.shields.io/badge/Status-Testing-orange) | Stage 2 | Universal FDM | PLA+ |
| [Cold Snap Wedge](projects/functional/tcg/cold-snap-wedge) | ![Status](https://img.shields.io/badge/Status-Released-green) | Stage 4 | Universal FDM | PLA+ |
| [Cold Snap Exhibit](projects/functional/tcg/cold-snap-exhibit) | ![Status](https://img.shields.io/badge/Status-Testing-orange) | Stage 2 | Universal FDM | PLA+ |
| [Cold Snap Cartridge](projects/functional/tcg/cold-snap-cartridge) | ![Status](https://img.shields.io/badge/Status-Draft-yellow) | Stage 1 | Universal FDM (Base & Pro) | PLA+ |
| [Cold Snap Stand](projects/functional/tcg/cold-snap-stand) | ![Status](https://img.shields.io/badge/Status-Draft-yellow) | Stage 1 | Universal FDM (3 Sizes) | PLA+ |
| [Frost Bite Can Tab Opener](projects/contests/creality-cloud/bottle-can-opener/entry-1-frost-bite) | ![Status](https://img.shields.io/badge/Status-Released-green) | Stage 4 | Universal FDM | PETG / PLA+ |

---

## Where to Download or Buy

If you're looking for pre-compiled, print-ready `.stl` and `.3mf` files, or if you'd prefer to buy a finished physical print, you can find us across the maker community:

- **Etsy (Physical Prints):** [Cold Front Forge](https://coldfrontforge.etsy.com/)
- **MakerWorld:** [@ColdFrontForge](https://makerworld.com/en/@ColdFrontForge)
- **Printables:** [@CFForge](https://www.printables.com/@CFForge_4259106)
- **Thangs:** [@ColdFrontForge](https://thangs.com/designer/ColdFrontForge)
- **Thingiverse:** [@ColdFrontForge](https://www.thingiverse.com/coldfrontforge/designs)
- **Creality Cloud:** [@ColdFrontForge](https://www.crealitycloud.com/user/2867011039/profile)

## Connect & Follow

Follow along with new model drops, behind-the-scenes print timelapses, and workshop updates:

- **Bluesky:** [@coldfrontforge.com](https://bsky.app/profile/coldfrontforge.com)
- **Instagram:** [@coldfrontforge](https://www.instagram.com/coldfrontforge/)
- **X (Twitter):** [@ColdFrontForge](https://x.com/ColdFrontForge)
- **Facebook:** [Cold Front Forge](https://www.facebook.com/ColdFrontForge)

---

## The OpenSCAD Philosophy

Sharing just an `.stl` file is like sharing a baked cake without the recipe.

By providing the original OpenSCAD (`.scad`) source files right here in this repository, you have the power to tweak dimensions, adjust tolerances, and completely remix these designs to fit your exact hardware and needs.

## How This Repo is Organized

To keep the root directory clean as the collection grows, all models are sorted by category inside the `projects/` folder:

- `/projects/decor/` — Trophies, display pieces, fan art, Slasher Spheres, and snap-fit emblems.
- `/projects/functional/` — Brackets, organizers, TCG accessories, printer mods, and [SnapNote](projects/functional/snapnote/).
- `/projects/helpers/` — Parametric helper modules, sub-assemblies (e.g., pokeball cores), and shared CAD assets (`assets/`).
- `/projects/contests/` — Event-driven design submissions organized by platform and challenge.

**Note on Collections & Contests:** Large series of related models are grouped into master sub-folders. For design competitions, each contest has a dedicated directory tracking prompt requirements, live submission URLs, and individual entry models.

Inside a typical project folder, you'll find:

- `src/[model_name].scad` — The original, customizable OpenSCAD file.
- `Makefile` — Project-level build script for automated STL compilation.
- `models/` — Locally built `.stl` meshes (gitignored; generated via `make`).
- `profiles/` — Pre-sliced `.3mf` slicer profiles (Creality / MakerWorld).
- `assets/` — Visual renders, WebP photography, and source vector files (`.svg`).
- `README.md` — Specific print settings, clearances, and assembly guides for that exact model.

## Remixes & Community

All designs in the Cold Front Forge repository are open-source. We highly encourage you to download, modify, and build upon these files! If you create a clever remix or add a cool new feature to one of our designs, please tag us or share your makes. We love seeing them out in the wild.

## Contributing & Issues

Because my time is split between this and larger software projects, my response time to issues will vary wildly depending on what else is on my plate. _"Eventually"_ is my guiding principle for bug fixes here.

- **Found an issue or need a tweak?** Feel free to open an issue! Just keep in mind it might take a bit for me to get to it if I'm on a break from 3D modeling.
- **Know how to fix it yourself?** Pull Requests are highly encouraged! If you spot a problem with a mesh, have a structural improvement for a bracket, or optimized an OpenSCAD script, send a PR. I am much faster at reviewing a good model and hitting "merge" than I am at starting a fix from scratch.

## License

All models and code in this repository are released under the **Creative Commons Attribution-NonCommercial-ShareAlike 4.0 International (CC BY-NC-SA 4.0)** license.

**What this means:**

- ✅ **Share:** You are free to copy and redistribute the material in any medium or format.
- ✅ **Adapt:** You can remix, transform, and build upon the material.
- ❌ **NonCommercial:** You may **not** use the material for commercial purposes (you cannot sell the digital files or physical prints).
- 🔄 **ShareAlike:** If you remix, transform, or build upon the material, you must distribute your contributions under the exact same license as the original.

**Want a physical version?** If you don't have a 3D printer and would like to purchase a high-quality physical print of one of these designs, visit our official storefront at **[Cold Front Forge on Etsy](https://coldfrontforge.etsy.com/)**.

_Note: If you are interested in commercial licensing for any of these designs, please reach out directly through [One Buffalo Labs](https://onebuffalolabs.com)._

---

### Legal Disclaimer

Certain designs in this repository (such as sports logos) are provided as **fan art** for personal, non-commercial use only. These designs are not affiliated with, authorized by, or endorsed by any professional sports franchise, league, or trademark holder.

**For full legal information and safety warnings, please see [LEGAL.md](LEGAL.md).**
