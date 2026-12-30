# Bear Necessities – Board Game Insert (OpenSCAD)

A parametric, support-free 3D-printable board game insert designed for **Bear Necessities**. All trays are engineered to fit snugly inside the original box without exceeding its inner dimensions.

## Box Constraints

Hard inner box dimensions: **170 × 120 × 36 mm** (L × W × H).

The OpenSCAD script includes built-in `assert()` checks that automatically validate these constraints whenever you tweak parameters:

| Check | Formula | Result | Limit | 
| ----- | ----- | ----- | ----- | 
| **Total Length (X)** | `95.6 + 73.6 mm` | `169.2 mm` | `≤ 170.0 mm` | 
| **Width (Y)** | `card_wid` / `side_wid` | `119.6 mm` | `≤ 120.0 mm` | 
| **Stacked Height (Z)** | `24.6 + 11.4 mm` | `36.0 mm` | `≤ 36.0 mm` | 
| **Side Tray Height (Z)** | `side_h` | `36.0 mm` | `= stacked_h` | 

## Trays Overview

Using the default settings (`fit_tol = 0.4 mm`, `use_stacking_lip = true`):

| Tray | Outer Dimensions (L × W × H) | Inner Compartment(s) | Notes | 
| ----- | ----- | ----- | ----- | 
| **Card Tray** | `95.6 × 119.6 × 26.0 mm` | 2× (`92.0 × 57.4 × 23.0 mm`\*) | Split along Y-axis with U-shaped finger cutouts & bottom push holes | 
| **Bee Token Tray** | `95.6 × 119.6 × 11.4 mm` | `92.0 × 116.0 × 9.8 mm` | 1.4 mm stacking foot nests into the card tray (adds **10.0 mm** height) | 
| **Side Tray** | `73.6 × 119.6 × 36.0 mm` | `70.0 × 116.0 × 34.4 mm` | Matches the full stacked height of the other two trays | 

*\*With `use_stacking_lip = false`, the trays stack flat and the card compartments get **24.4 mm** of inner height.*

## Features

* **100% Parametric:** Easily adjust tolerances, wall thicknesses, or split orientation in OpenSCAD.

* **Built-in Constraint Validation:** Automatic `assert()` checks prevent generating trays that won't fit the box.

* **Easy Card Removal:** Dual U-shaped side cutouts and optional bottom finger holes to lift even the last card effortlessly.

* **Support-Free Stacking Lip:** The bee token tray features a 45° chamfered transition from its nesting foot to full width—no supports or bridging required.

* **Scooped Token Floors:** Rounded interior bottom edges make picking up small tokens quick and easy.

## Customization (`view_mode` & Key Parameters)

Open the `.scad` file in [OpenSCAD](https://openscad.org/) and use the Customizer panel (or edit the top of the file):

* `view_mode`:

  * `"box"` – Preview all trays inside a transparent wireframe of the box.

  * `"exploded"` – Exploded view showing how the trays align.

  * `"print"` – Lays out all three trays flat on the build plate (`~177.2 × 247.2 mm`).

  * `"card"`, `"bee"`, `"side"` – Render an individual tray for STL export.

* `fit_tol` (`0.4`): Total horizontal clearance subtracted per tray so they slide smoothly into the box.

* `z_tol` (`0.0`): Optional extra lid clearance (try `0.2`–`0.3 mm` if your box lid sits too tight).

* `card_split_axis`:

  * `"Y"` – Two compartments of `92.0 × 57.4 mm`.

  * `"X"` – Two compartments of `45.4 × 116.0 mm`.

* `use_stacking_lip` (`true`): Toggle the interlocking rim between the card tray and bee token tray.

* `bee_scoop_r` / `side_scoop_r`: Set to `0` if you prefer flat, sharp inner bottom corners (e.g., for storing cardboard tiles upright).

## Printing Recommendations

* **Material:** PLA or PETG

* **Layer height:** `0.2 mm`

* **Infill:** `10–15%`

* **Supports:** **None required**

* **Walls/Perimeters:** `3` (matches `wall_t = 1.8 mm` cleanly with a `0.4 mm` nozzle)

## Repository Contents

* `bear_necessities_insert.scad` – Parametric OpenSCAD source file

* `stl/` – Pre-exported STL files ready for slicing:

  * `card_tray.stl`

  * `bee_tray.stl`

  * `side_tray.stl`

  * `all_trays_plate.stl` *(optional)*

* `Images/` – Photos of the very first test print

## License

Feel free to print, modify, and remix for personal use. Credit and improvements via Pull Requests are always welcome!