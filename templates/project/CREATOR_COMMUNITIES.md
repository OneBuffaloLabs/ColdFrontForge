<!--
CREATOR_COMMUNITIES.md Template
Purpose: Internal metadata tracking for publishing models across creator platforms.
-->

# Creator Communities Config — [Model Name]

Publishing metadata and platform inputs for [Model Name]. Use `LISTING.md` for description text and `SUMMARY.md` for short summary text.

---

## Universal Tags

<!-- Use spaces instead of hyphens (most platforms treat multi-word tags as space-separated) -->
`cold front forge`, `[product line]`, `[primary function]`, `[use category]`

---

## MakerWorld

- **Categories:** [e.g., Household > Home Decor / Magnets | Toys & Games > Tabletop Games]
- **Profiles / Plates:**
  - [Profile 1]: [Variant / Bed size]
  - [Profile 2]: [Variant / Bed size]
- **3MF Note:** Convert Creality/non-Bambu `.3mf` files for MakerWorld using `https://meshory.com/3mf-converter`.

---

## Printables

- **Category:** [e.g., Household > Other House Equipment / Magnets | Hobby & Makers > Board Games]
- **Files:** Attach `.3mf` print profiles from `profiles/` as primary, and individual `.stl` meshes built into `models/` (e.g., `models/v1/`). Do not upload `.scad` (source lives on the ColdFrontForge GitHub repo).

---

## Creality Cloud

- **Category:** [e.g., Household > Home Decorations & Ornaments | Daily Necessities > Kitchen Gadgets | Hobbies & DIY > Props & Cosplay]
- **Model Files:** Upload `.stl` and `.3mf` packages only (source lives on the ColdFrontForge GitHub repo).
- **Print Settings Name (≤60 chars):** [e.g., `No-AMS 3-Color Profile (0.20mm, Arachne)` — avoid putting a specific printer model in the title]
- **Print Setting Description:** [Short plain-text notes on plates/filament/tested printer, e.g., `Tested on Creality K2 SE (works on any 180×180+ printer)`]
- **Note:** External links are stripped; plain text only (use `LISTING.md` verbatim).
