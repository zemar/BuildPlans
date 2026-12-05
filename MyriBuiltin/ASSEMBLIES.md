# Myri Built-in — assemblies and cut list

Generated from the embedded design in `MyriBuiltin.py` (manifest version 3.0.0). This replaces the older assembly notes. This cut list covers **143 wood parts in 17 assemblies**.

## Reading the cut list

- Dimensions are **finished rectangular blanks, L × W × T**, before machining the listed dados or leg tapers. Length follows the modeled grain direction; thickness is the smaller remaining dimension.
- Both inches and millimeters are shown; conversion is exactly **1 in = 25.4 mm**. Display rounding is six decimal places for inches and four for millimeters. Repeating dimensions have not been rounded to a standard saw fraction.
- `Axes L/W/T` maps each blank dimension to model axes: X is left/right, Y is front/back, Z is vertical. Dado notes use those model axes; “low” and “high” mean the smaller and larger local coordinate faces, independent of installation position.
- Quantities include every modeled wood part. Identical repeated parts are combined only within their assembly when their names, dimensions, material, grain, and machining data match.
- These are model-derived dimensions, not a completed stock-nesting or construction validation. No kerf, waste, milling allowance, edge banding, scribing, hardware, or unmodeled joinery allowance has been added. Measure actual plywood thickness and verify mating joints and hardware clearances before cutting.
- Nominal modeled plywood thicknesses are **0.25 in / 6.35 mm**, **0.5 in / 12.7 mm**, and **0.75 in / 19.05 mm**. The list includes dado engagement already present in the model; do not add it again.

## Material quantities

Counts are finished pieces, not sheet or board purchase quantities.

| Material | Pieces |
| --- | ---: |
| Walnut plywood | 56 |
| Baltic birch plywood | 30 |
| Solid purpleheart | 35 |
| Solid walnut | 8 |
| Solid maple | 14 |
| **Total wood parts** | **143** |

## Assembly overview

Bounding dimensions below are the wood-only assembly extents in X × Y × Z. They are not blank dimensions or a verified doorway clearance. Site-installed groups may span separate locations.

| Assembly | Wood parts | X × Y × Z (in) | X × Y × Z (mm) |
| --- | ---: | --- | --- |
| D1 Desk lower surround | 5 | 45.625 × 13 × 48.75 | 1158.875 × 330.2 × 1238.25 |
| D2 Desk drawer pedestal | 28 | 15 × 22.75 × 29.25 | 381 × 577.85 × 742.95 |
| D3 Desk full-width upper | 7 | 45.625 × 13.75 × 46.75 | 1158.875 × 349.25 × 1187.45 |
| N1 Nightstand drawers | 26 | 23.625 × 13.75 × 28.75 | 600.075 × 349.25 × 730.25 |
| N2 Nightstand open shelves | 12 | 23.625 × 13.75 × 66.75 | 600.075 × 349.25 × 1695.45 |
| B1 Bridge cabinet | 7 | 19.583333 × 13.75 × 23.5 | 497.4167 × 349.25 × 596.9 |
| B2 Bridge cabinet | 7 | 19.583333 × 13.75 × 23.5 | 497.4167 × 349.25 × 596.9 |
| B3 Bridge cabinet | 7 | 19.583333 × 13.75 × 23.5 | 497.4167 × 349.25 × 596.9 |
| H1 Open headboard carcass | 8 | 58.75 × 13.75 × 72 | 1492.25 × 349.25 × 1828.8 |
| I1 Site-installed top and trim | 1 | 44.125 × 23 × 1.5 | 1120.775 × 584.2 × 38.1 |
| D5 Desk right support panel | 2 | 0.75 × 23 × 29.25 | 19.05 × 584.2 × 742.95 |
| F1 Bed left rail and ledge | 2 | 2.5 × 76 × 8 | 63.5 × 1930.4 × 203.2 |
| F2 Bed right rail and ledge | 2 | 2.5 × 76 × 8 | 63.5 × 1930.4 × 203.2 |
| F3 Bed foot assembly | 3 | 57 × 1.5 × 16 | 1447.8 × 38.1 × 406.4 |
| I2 Bed parts - assemble in room | 16 | 54 × 76 × 8 | 1371.6 × 1930.4 × 203.2 |
| I3 Shared face frames - fit after installation | 6 | 128 × 0.75 × 95.5 | 3251.2 × 19.05 × 2425.7 |
| I4 Shared horizontal face frames - fit after installation | 4 | 102.875 × 0.75 × 47.5 | 2613.025 × 19.05 × 1206.5 |

## Wood cut list by assembly

### D1 Desk lower surround

5 wood parts. Shop assembly.

| Part | Qty | Material | L × W × T (in) | L × W × T (mm) | Axes L/W/T | Machining |
| --- | ---: | --- | --- | --- | --- | --- |
| D1 Desk lower surround left side | 1 | Walnut plywood | 48.75 × 13 × 0.75 | 1238.25 × 330.2 × 19.05 | Z/Y/X | Dado: high X face; depth 0.25 in / 6.35 mm; width 0.25 in / 6.35 mm along Y; starts 12 in / 304.8 mm from low Y; runs full Z. |
| D1 Desk lower surround right side | 1 | Walnut plywood | 48.75 × 13 × 0.75 | 1238.25 × 330.2 × 19.05 | Z/Y/X | Dado: low X face; depth 0.25 in / 6.35 mm; width 0.25 in / 6.35 mm along Y; starts 12 in / 304.8 mm from low Y; runs full Z. |
| D1 Desk lower surround top | 1 | Walnut plywood | 44.125 × 13 × 0.75 | 1120.775 × 330.2 × 19.05 | X/Y/Z | Dado: low Z face; depth 0.25 in / 6.35 mm; width 0.25 in / 6.35 mm along Y; starts 12 in / 304.8 mm from low Y; runs full X. |
| D1 Desk lower surround back | 1 | Walnut plywood | 48.25 × 44.625 × 0.25 | 1225.55 × 1133.475 × 6.35 | Z/X/Y | — |
| D1 Desk lower surround top mounting brace | 1 | Walnut plywood | 44.125 × 3 × 0.75 | 1120.775 × 76.2 × 19.05 | X/Z/Y | — |

### D2 Desk drawer pedestal

28 wood parts. Shop assembly.

| Part | Qty | Material | L × W × T (in) | L × W × T (mm) | Axes L/W/T | Machining |
| --- | ---: | --- | --- | --- | --- | --- |
| D2 Desk drawer pedestal left side | 1 | Walnut plywood | 29.25 × 22 × 0.75 | 742.95 × 558.8 × 19.05 | Z/Y/X | Dado: high X face; depth 0.25 in / 6.35 mm; width 0.25 in / 6.35 mm along Y; starts 21 in / 533.4 mm from low Y; runs full Z. |
| D2 Desk drawer pedestal right side | 1 | Walnut plywood | 29.25 × 22 × 0.75 | 742.95 × 558.8 × 19.05 | Z/Y/X | Dado: low X face; depth 0.25 in / 6.35 mm; width 0.25 in / 6.35 mm along Y; starts 21 in / 533.4 mm from low Y; runs full Z. |
| D2 Desk drawer pedestal top | 1 | Walnut plywood | 22 × 13.5 × 0.75 | 558.8 × 342.9 × 19.05 | Y/X/Z | Dado: low Z face; depth 0.25 in / 6.35 mm; width 0.25 in / 6.35 mm along Y; starts 21 in / 533.4 mm from low Y; runs full X. |
| D2 Desk drawer pedestal bottom | 1 | Walnut plywood | 22 × 13.5 × 0.75 | 558.8 × 342.9 × 19.05 | Y/X/Z | Dado: high Z face; depth 0.25 in / 6.35 mm; width 0.25 in / 6.35 mm along Y; starts 21 in / 533.4 mm from low Y; runs full X. |
| D2 Desk drawer pedestal back | 1 | Walnut plywood | 28.25 × 14 × 0.25 | 717.55 × 355.6 × 6.35 | Z/X/Y | — |
| D2 Desk drawer pedestal top mounting brace | 1 | Walnut plywood | 13.5 × 3 × 0.75 | 342.9 × 76.2 × 19.05 | X/Z/Y | — |
| Desk file drawer front | 1 | Solid purpleheart | 13.6875 × 13.25 × 0.75 | 347.6625 × 336.55 × 19.05 | Z/X/Y | — |
| Desk file drawer bottom | 1 | Baltic birch plywood | 20.5 × 12 × 0.5 | 520.7 × 304.8 × 12.7 | Y/X/Z | — |
| Desk file drawer side 1 | 1 | Baltic birch plywood | 21 × 12.6875 × 0.5 | 533.4 × 322.2625 × 12.7 | Y/Z/X | Dado: high X face; depth 0.25 in / 6.35 mm; width 0.5 in / 12.7 mm along Z; starts 0.5 in / 12.7 mm from low Z; runs full Y. |
| Desk file drawer side 2 | 1 | Baltic birch plywood | 21 × 12.6875 × 0.5 | 533.4 × 322.2625 × 12.7 | Y/Z/X | Dado: low X face; depth 0.25 in / 6.35 mm; width 0.5 in / 12.7 mm along Z; starts 0.5 in / 12.7 mm from low Z; runs full Y. |
| Desk file drawer end 1 | 1 | Baltic birch plywood | 12.6875 × 11.5 × 0.5 | 322.2625 × 292.1 × 12.7 | Z/X/Y | Dado: high Y face; depth 0.25 in / 6.35 mm; width 0.5 in / 12.7 mm along Z; starts 0.5 in / 12.7 mm from low Z; runs full X. |
| Desk file drawer end 2 | 1 | Baltic birch plywood | 12.6875 × 11.5 × 0.5 | 322.2625 × 292.1 × 12.7 | Z/X/Y | Dado: low Y face; depth 0.25 in / 6.35 mm; width 0.5 in / 12.7 mm along Z; starts 0.5 in / 12.7 mm from low Z; runs full X. |
| Desk drawer 2 front | 1 | Solid purpleheart | 13.25 × 6.78125 × 0.75 | 336.55 × 172.2438 × 19.05 | X/Z/Y | — |
| Desk drawer 2 bottom | 1 | Baltic birch plywood | 20.5 × 12 × 0.5 | 520.7 × 304.8 × 12.7 | Y/X/Z | — |
| Desk drawer 2 side 1 | 1 | Baltic birch plywood | 21 × 5.78125 × 0.5 | 533.4 × 146.8438 × 12.7 | Y/Z/X | Dado: high X face; depth 0.25 in / 6.35 mm; width 0.5 in / 12.7 mm along Z; starts 0.5 in / 12.7 mm from low Z; runs full Y. |
| Desk drawer 2 side 2 | 1 | Baltic birch plywood | 21 × 5.78125 × 0.5 | 533.4 × 146.8438 × 12.7 | Y/Z/X | Dado: low X face; depth 0.25 in / 6.35 mm; width 0.5 in / 12.7 mm along Z; starts 0.5 in / 12.7 mm from low Z; runs full Y. |
| Desk drawer 2 end 1 | 1 | Baltic birch plywood | 11.5 × 5.78125 × 0.5 | 292.1 × 146.8438 × 12.7 | X/Z/Y | Dado: high Y face; depth 0.25 in / 6.35 mm; width 0.5 in / 12.7 mm along Z; starts 0.5 in / 12.7 mm from low Z; runs full X. |
| Desk drawer 2 end 2 | 1 | Baltic birch plywood | 11.5 × 5.78125 × 0.5 | 292.1 × 146.8438 × 12.7 | X/Z/Y | Dado: low Y face; depth 0.25 in / 6.35 mm; width 0.5 in / 12.7 mm along Z; starts 0.5 in / 12.7 mm from low Z; runs full X. |
| Desk drawer 3 front | 1 | Solid purpleheart | 13.25 × 6.78125 × 0.75 | 336.55 × 172.2438 × 19.05 | X/Z/Y | — |
| Desk drawer 3 bottom | 1 | Baltic birch plywood | 20.5 × 12 × 0.5 | 520.7 × 304.8 × 12.7 | Y/X/Z | — |
| Desk drawer 3 side 1 | 1 | Baltic birch plywood | 21 × 5.78125 × 0.5 | 533.4 × 146.8438 × 12.7 | Y/Z/X | Dado: high X face; depth 0.25 in / 6.35 mm; width 0.5 in / 12.7 mm along Z; starts 0.5 in / 12.7 mm from low Z; runs full Y. |
| Desk drawer 3 side 2 | 1 | Baltic birch plywood | 21 × 5.78125 × 0.5 | 533.4 × 146.8438 × 12.7 | Y/Z/X | Dado: low X face; depth 0.25 in / 6.35 mm; width 0.5 in / 12.7 mm along Z; starts 0.5 in / 12.7 mm from low Z; runs full Y. |
| Desk drawer 3 end 1 | 1 | Baltic birch plywood | 11.5 × 5.78125 × 0.5 | 292.1 × 146.8438 × 12.7 | X/Z/Y | Dado: high Y face; depth 0.25 in / 6.35 mm; width 0.5 in / 12.7 mm along Z; starts 0.5 in / 12.7 mm from low Z; runs full X. |
| Desk drawer 3 end 2 | 1 | Baltic birch plywood | 11.5 × 5.78125 × 0.5 | 292.1 × 146.8438 × 12.7 | X/Z/Y | Dado: low Y face; depth 0.25 in / 6.35 mm; width 0.5 in / 12.7 mm along Z; starts 0.5 in / 12.7 mm from low Z; runs full X. |
| D2 Desk drawer pedestal left side purpleheart frame | 1 | Solid purpleheart | 29.25 × 0.75 × 0.75 | 742.95 × 19.05 × 19.05 | Z/X/Y | — |
| D2 Desk drawer pedestal right side purpleheart frame | 1 | Solid purpleheart | 29.25 × 0.75 × 0.75 | 742.95 × 19.05 × 19.05 | Z/X/Y | — |
| D2 Desk drawer pedestal bottom purpleheart frame | 1 | Solid purpleheart | 13.5 × 0.75 × 0.75 | 342.9 × 19.05 × 19.05 | X/Y/Z | — |
| D2 Desk drawer pedestal top purpleheart frame | 1 | Solid purpleheart | 13.5 × 0.75 × 0.75 | 342.9 × 19.05 × 19.05 | X/Y/Z | — |

### D3 Desk full-width upper

7 wood parts. Shop assembly.

| Part | Qty | Material | L × W × T (in) | L × W × T (mm) | Axes L/W/T | Machining |
| --- | ---: | --- | --- | --- | --- | --- |
| D3 Desk full-width upper left side | 1 | Walnut plywood | 46.75 × 13 × 0.75 | 1187.45 × 330.2 × 19.05 | Z/Y/X | Dado: high X face; depth 0.25 in / 6.35 mm; width 0.25 in / 6.35 mm along Y; starts 12 in / 304.8 mm from low Y; runs full Z. |
| D3 Desk full-width upper right side | 1 | Walnut plywood | 46.75 × 13 × 0.75 | 1187.45 × 330.2 × 19.05 | Z/Y/X | Dado: low X face; depth 0.25 in / 6.35 mm; width 0.25 in / 6.35 mm along Y; starts 12 in / 304.8 mm from low Y; runs full Z. |
| D3 Desk full-width upper top | 1 | Walnut plywood | 44.125 × 13 × 0.75 | 1120.775 × 330.2 × 19.05 | X/Y/Z | Dado: low Z face; depth 0.25 in / 6.35 mm; width 0.25 in / 6.35 mm along Y; starts 12 in / 304.8 mm from low Y; runs full X. |
| D3 Desk full-width upper shelf 1 | 1 | Walnut plywood | 44.125 × 12 × 0.75 | 1120.775 × 304.8 × 19.05 | X/Y/Z | — |
| D3 Desk full-width upper back | 1 | Walnut plywood | 46.25 × 44.625 × 0.25 | 1174.75 × 1133.475 × 6.35 | Z/X/Y | — |
| D3 Desk full-width upper top mounting brace | 1 | Walnut plywood | 44.125 × 3 × 0.75 | 1120.775 × 76.2 × 19.05 | X/Z/Y | — |
| D3 Desk full-width upper shelf 1 purpleheart frame | 1 | Solid purpleheart | 44.125 × 0.75 × 0.75 | 1120.775 × 19.05 × 19.05 | X/Y/Z | — |

### N1 Nightstand drawers

26 wood parts. Shop assembly.

| Part | Qty | Material | L × W × T (in) | L × W × T (mm) | Axes L/W/T | Machining |
| --- | ---: | --- | --- | --- | --- | --- |
| N1 Nightstand drawers left side | 1 | Walnut plywood | 28.75 × 13 × 0.75 | 730.25 × 330.2 × 19.05 | Z/Y/X | Dado: high X face; depth 0.25 in / 6.35 mm; width 0.25 in / 6.35 mm along Y; starts 12 in / 304.8 mm from low Y; runs full Z. |
| N1 Nightstand drawers right side | 1 | Walnut plywood | 28.75 × 13 × 0.75 | 730.25 × 330.2 × 19.05 | Z/Y/X | Dado: low X face; depth 0.25 in / 6.35 mm; width 0.25 in / 6.35 mm along Y; starts 12 in / 304.8 mm from low Y; runs full Z. |
| N1 Nightstand drawers top | 1 | Walnut plywood | 22.125 × 13 × 0.75 | 561.975 × 330.2 × 19.05 | X/Y/Z | Dado: low Z face; depth 0.25 in / 6.35 mm; width 0.25 in / 6.35 mm along Y; starts 12 in / 304.8 mm from low Y; runs full X. |
| N1 Nightstand drawers bottom | 1 | Walnut plywood | 22.125 × 13 × 0.75 | 561.975 × 330.2 × 19.05 | X/Y/Z | Dado: high Z face; depth 0.25 in / 6.35 mm; width 0.25 in / 6.35 mm along Y; starts 12 in / 304.8 mm from low Y; runs full X. |
| N1 Nightstand drawers back | 1 | Walnut plywood | 27.75 × 22.625 × 0.25 | 704.85 × 574.675 × 6.35 | Z/X/Y | — |
| N1 Nightstand drawers top mounting brace | 1 | Walnut plywood | 22.125 × 3 × 0.75 | 561.975 × 76.2 × 19.05 | X/Z/Y | — |
| Nightstand drawer front 1 | 1 | Solid purpleheart | 21.875 × 8.916667 × 0.75 | 555.625 × 226.4833 × 19.05 | X/Z/Y | — |
| Nightstand drawer 1 bottom | 1 | Baltic birch plywood | 20.625 × 11.5 × 0.5 | 523.875 × 292.1 × 12.7 | X/Y/Z | — |
| Nightstand drawer 1 side 1 | 1 | Baltic birch plywood | 12 × 7.916667 × 0.5 | 304.8 × 201.0833 × 12.7 | Y/Z/X | Dado: high X face; depth 0.25 in / 6.35 mm; width 0.5 in / 12.7 mm along Z; starts 0.5 in / 12.7 mm from low Z; runs full Y. |
| Nightstand drawer 1 side 2 | 1 | Baltic birch plywood | 12 × 7.916667 × 0.5 | 304.8 × 201.0833 × 12.7 | Y/Z/X | Dado: low X face; depth 0.25 in / 6.35 mm; width 0.5 in / 12.7 mm along Z; starts 0.5 in / 12.7 mm from low Z; runs full Y. |
| Nightstand drawer 1 end 1 | 1 | Baltic birch plywood | 20.125 × 7.916667 × 0.5 | 511.175 × 201.0833 × 12.7 | X/Z/Y | Dado: high Y face; depth 0.25 in / 6.35 mm; width 0.5 in / 12.7 mm along Z; starts 0.5 in / 12.7 mm from low Z; runs full X. |
| Nightstand drawer 1 end 2 | 1 | Baltic birch plywood | 20.125 × 7.916667 × 0.5 | 511.175 × 201.0833 × 12.7 | X/Z/Y | Dado: low Y face; depth 0.25 in / 6.35 mm; width 0.5 in / 12.7 mm along Z; starts 0.5 in / 12.7 mm from low Z; runs full X. |
| Nightstand drawer front 2 | 1 | Solid purpleheart | 21.875 × 8.916667 × 0.75 | 555.625 × 226.4833 × 19.05 | X/Z/Y | — |
| Nightstand drawer 2 bottom | 1 | Baltic birch plywood | 20.625 × 11.5 × 0.5 | 523.875 × 292.1 × 12.7 | X/Y/Z | — |
| Nightstand drawer 2 side 1 | 1 | Baltic birch plywood | 12 × 7.916667 × 0.5 | 304.8 × 201.0833 × 12.7 | Y/Z/X | Dado: high X face; depth 0.25 in / 6.35 mm; width 0.5 in / 12.7 mm along Z; starts 0.5 in / 12.7 mm from low Z; runs full Y. |
| Nightstand drawer 2 side 2 | 1 | Baltic birch plywood | 12 × 7.916667 × 0.5 | 304.8 × 201.0833 × 12.7 | Y/Z/X | Dado: low X face; depth 0.25 in / 6.35 mm; width 0.5 in / 12.7 mm along Z; starts 0.5 in / 12.7 mm from low Z; runs full Y. |
| Nightstand drawer 2 end 1 | 1 | Baltic birch plywood | 20.125 × 7.916667 × 0.5 | 511.175 × 201.0833 × 12.7 | X/Z/Y | Dado: high Y face; depth 0.25 in / 6.35 mm; width 0.5 in / 12.7 mm along Z; starts 0.5 in / 12.7 mm from low Z; runs full X. |
| Nightstand drawer 2 end 2 | 1 | Baltic birch plywood | 20.125 × 7.916667 × 0.5 | 511.175 × 201.0833 × 12.7 | X/Z/Y | Dado: low Y face; depth 0.25 in / 6.35 mm; width 0.5 in / 12.7 mm along Z; starts 0.5 in / 12.7 mm from low Z; runs full X. |
| Nightstand drawer front 3 | 1 | Solid purpleheart | 21.875 × 8.916667 × 0.75 | 555.625 × 226.4833 × 19.05 | X/Z/Y | — |
| Nightstand drawer 3 bottom | 1 | Baltic birch plywood | 20.625 × 11.5 × 0.5 | 523.875 × 292.1 × 12.7 | X/Y/Z | — |
| Nightstand drawer 3 side 1 | 1 | Baltic birch plywood | 12 × 7.916667 × 0.5 | 304.8 × 201.0833 × 12.7 | Y/Z/X | Dado: high X face; depth 0.25 in / 6.35 mm; width 0.5 in / 12.7 mm along Z; starts 0.5 in / 12.7 mm from low Z; runs full Y. |
| Nightstand drawer 3 side 2 | 1 | Baltic birch plywood | 12 × 7.916667 × 0.5 | 304.8 × 201.0833 × 12.7 | Y/Z/X | Dado: low X face; depth 0.25 in / 6.35 mm; width 0.5 in / 12.7 mm along Z; starts 0.5 in / 12.7 mm from low Z; runs full Y. |
| Nightstand drawer 3 end 1 | 1 | Baltic birch plywood | 20.125 × 7.916667 × 0.5 | 511.175 × 201.0833 × 12.7 | X/Z/Y | Dado: high Y face; depth 0.25 in / 6.35 mm; width 0.5 in / 12.7 mm along Z; starts 0.5 in / 12.7 mm from low Z; runs full X. |
| Nightstand drawer 3 end 2 | 1 | Baltic birch plywood | 20.125 × 7.916667 × 0.5 | 511.175 × 201.0833 × 12.7 | X/Z/Y | Dado: low Y face; depth 0.25 in / 6.35 mm; width 0.5 in / 12.7 mm along Z; starts 0.5 in / 12.7 mm from low Z; runs full X. |
| N1 Nightstand drawers bottom purpleheart frame | 1 | Solid purpleheart | 22.125 × 0.75 × 0.75 | 561.975 × 19.05 × 19.05 | X/Y/Z | — |
| N1 Nightstand drawers top purpleheart frame | 1 | Solid purpleheart | 22.125 × 0.75 × 0.75 | 561.975 × 19.05 × 19.05 | X/Y/Z | — |

### N2 Nightstand open shelves

12 wood parts. Shop assembly.

| Part | Qty | Material | L × W × T (in) | L × W × T (mm) | Axes L/W/T | Machining |
| --- | ---: | --- | --- | --- | --- | --- |
| N2 Nightstand open shelves left side | 1 | Walnut plywood | 66.75 × 13 × 0.75 | 1695.45 × 330.2 × 19.05 | Z/Y/X | Dado: high X face; depth 0.25 in / 6.35 mm; width 0.25 in / 6.35 mm along Y; starts 12 in / 304.8 mm from low Y; runs full Z. |
| N2 Nightstand open shelves right side | 1 | Walnut plywood | 66.75 × 13 × 0.75 | 1695.45 × 330.2 × 19.05 | Z/Y/X | Dado: low X face; depth 0.25 in / 6.35 mm; width 0.25 in / 6.35 mm along Y; starts 12 in / 304.8 mm from low Y; runs full Z. |
| N2 Nightstand open shelves top | 1 | Walnut plywood | 22.125 × 13 × 0.75 | 561.975 × 330.2 × 19.05 | X/Y/Z | Dado: low Z face; depth 0.25 in / 6.35 mm; width 0.25 in / 6.35 mm along Y; starts 12 in / 304.8 mm from low Y; runs full X. |
| N2 Nightstand open shelves shelf 1 | 1 | Walnut plywood | 22.125 × 12 × 0.75 | 561.975 × 304.8 × 19.05 | X/Y/Z | — |
| N2 Nightstand open shelves shelf 2 | 1 | Walnut plywood | 22.125 × 12 × 0.75 | 561.975 × 304.8 × 19.05 | X/Y/Z | — |
| N2 Nightstand open shelves shelf 3 | 1 | Walnut plywood | 22.125 × 12 × 0.75 | 561.975 × 304.8 × 19.05 | X/Y/Z | — |
| N2 Nightstand open shelves back | 1 | Walnut plywood | 66.25 × 22.625 × 0.25 | 1682.75 × 574.675 × 6.35 | Z/X/Y | — |
| N2 Nightstand open shelves top mounting brace | 1 | Walnut plywood | 22.125 × 3 × 0.75 | 561.975 × 76.2 × 19.05 | X/Z/Y | — |
| N2 Nightstand open shelves shelf 1 purpleheart frame | 1 | Solid purpleheart | 22.125 × 0.75 × 0.75 | 561.975 × 19.05 × 19.05 | X/Y/Z | — |
| N2 Nightstand open shelves shelf 2 purpleheart frame | 1 | Solid purpleheart | 22.125 × 0.75 × 0.75 | 561.975 × 19.05 × 19.05 | X/Y/Z | — |
| N2 Nightstand open shelves shelf 3 purpleheart frame | 1 | Solid purpleheart | 22.125 × 0.75 × 0.75 | 561.975 × 19.05 × 19.05 | X/Y/Z | — |
| N2 Nightstand open shelves top purpleheart frame | 1 | Solid purpleheart | 22.125 × 0.75 × 0.75 | 561.975 × 19.05 × 19.05 | X/Y/Z | — |

### B1 Bridge cabinet

7 wood parts. Shop assembly.

| Part | Qty | Material | L × W × T (in) | L × W × T (mm) | Axes L/W/T | Machining |
| --- | ---: | --- | --- | --- | --- | --- |
| B1 Bridge cabinet left side | 1 | Walnut plywood | 23.5 × 13 × 0.75 | 596.9 × 330.2 × 19.05 | Z/Y/X | Dado: high X face; depth 0.25 in / 6.35 mm; width 0.25 in / 6.35 mm along Y; starts 12 in / 304.8 mm from low Y; runs full Z. |
| B1 Bridge cabinet right side | 1 | Walnut plywood | 23.5 × 13 × 0.75 | 596.9 × 330.2 × 19.05 | Z/Y/X | Dado: low X face; depth 0.25 in / 6.35 mm; width 0.25 in / 6.35 mm along Y; starts 12 in / 304.8 mm from low Y; runs full Z. |
| B1 Bridge cabinet top | 1 | Walnut plywood | 18.083333 × 13 × 0.75 | 459.3167 × 330.2 × 19.05 | X/Y/Z | Dado: low Z face; depth 0.25 in / 6.35 mm; width 0.25 in / 6.35 mm along Y; starts 12 in / 304.8 mm from low Y; runs full X. |
| B1 Bridge cabinet bottom | 1 | Walnut plywood | 18.083333 × 13 × 0.75 | 459.3167 × 330.2 × 19.05 | X/Y/Z | Dado: high Z face; depth 0.25 in / 6.35 mm; width 0.25 in / 6.35 mm along Y; starts 12 in / 304.8 mm from low Y; runs full X. |
| B1 Bridge cabinet back | 1 | Walnut plywood | 22.5 × 18.583333 × 0.25 | 571.5 × 472.0167 × 6.35 | Z/X/Y | — |
| B1 Bridge cabinet top mounting brace | 1 | Walnut plywood | 18.083333 × 3 × 0.75 | 459.3167 × 76.2 × 19.05 | X/Z/Y | — |
| Bridge door 1 | 1 | Solid purpleheart | 21.75 × 17.833333 × 0.75 | 552.45 × 452.9667 × 19.05 | Z/X/Y | — |

### B2 Bridge cabinet

7 wood parts. Shop assembly.

| Part | Qty | Material | L × W × T (in) | L × W × T (mm) | Axes L/W/T | Machining |
| --- | ---: | --- | --- | --- | --- | --- |
| B2 Bridge cabinet left side | 1 | Walnut plywood | 23.5 × 13 × 0.75 | 596.9 × 330.2 × 19.05 | Z/Y/X | Dado: high X face; depth 0.25 in / 6.35 mm; width 0.25 in / 6.35 mm along Y; starts 12 in / 304.8 mm from low Y; runs full Z. |
| B2 Bridge cabinet right side | 1 | Walnut plywood | 23.5 × 13 × 0.75 | 596.9 × 330.2 × 19.05 | Z/Y/X | Dado: low X face; depth 0.25 in / 6.35 mm; width 0.25 in / 6.35 mm along Y; starts 12 in / 304.8 mm from low Y; runs full Z. |
| B2 Bridge cabinet top | 1 | Walnut plywood | 18.083333 × 13 × 0.75 | 459.3167 × 330.2 × 19.05 | X/Y/Z | Dado: low Z face; depth 0.25 in / 6.35 mm; width 0.25 in / 6.35 mm along Y; starts 12 in / 304.8 mm from low Y; runs full X. |
| B2 Bridge cabinet bottom | 1 | Walnut plywood | 18.083333 × 13 × 0.75 | 459.3167 × 330.2 × 19.05 | X/Y/Z | Dado: high Z face; depth 0.25 in / 6.35 mm; width 0.25 in / 6.35 mm along Y; starts 12 in / 304.8 mm from low Y; runs full X. |
| B2 Bridge cabinet back | 1 | Walnut plywood | 22.5 × 18.583333 × 0.25 | 571.5 × 472.0167 × 6.35 | Z/X/Y | — |
| B2 Bridge cabinet top mounting brace | 1 | Walnut plywood | 18.083333 × 3 × 0.75 | 459.3167 × 76.2 × 19.05 | X/Z/Y | — |
| Bridge door 2 | 1 | Solid purpleheart | 21.75 × 17.833333 × 0.75 | 552.45 × 452.9667 × 19.05 | Z/X/Y | — |

### B3 Bridge cabinet

7 wood parts. Shop assembly.

| Part | Qty | Material | L × W × T (in) | L × W × T (mm) | Axes L/W/T | Machining |
| --- | ---: | --- | --- | --- | --- | --- |
| B3 Bridge cabinet left side | 1 | Walnut plywood | 23.5 × 13 × 0.75 | 596.9 × 330.2 × 19.05 | Z/Y/X | Dado: high X face; depth 0.25 in / 6.35 mm; width 0.25 in / 6.35 mm along Y; starts 12 in / 304.8 mm from low Y; runs full Z. |
| B3 Bridge cabinet right side | 1 | Walnut plywood | 23.5 × 13 × 0.75 | 596.9 × 330.2 × 19.05 | Z/Y/X | Dado: low X face; depth 0.25 in / 6.35 mm; width 0.25 in / 6.35 mm along Y; starts 12 in / 304.8 mm from low Y; runs full Z. |
| B3 Bridge cabinet top | 1 | Walnut plywood | 18.083333 × 13 × 0.75 | 459.3167 × 330.2 × 19.05 | X/Y/Z | Dado: low Z face; depth 0.25 in / 6.35 mm; width 0.25 in / 6.35 mm along Y; starts 12 in / 304.8 mm from low Y; runs full X. |
| B3 Bridge cabinet bottom | 1 | Walnut plywood | 18.083333 × 13 × 0.75 | 459.3167 × 330.2 × 19.05 | X/Y/Z | Dado: high Z face; depth 0.25 in / 6.35 mm; width 0.25 in / 6.35 mm along Y; starts 12 in / 304.8 mm from low Y; runs full X. |
| B3 Bridge cabinet back | 1 | Walnut plywood | 22.5 × 18.583333 × 0.25 | 571.5 × 472.0167 × 6.35 | Z/X/Y | — |
| B3 Bridge cabinet top mounting brace | 1 | Walnut plywood | 18.083333 × 3 × 0.75 | 459.3167 × 76.2 × 19.05 | X/Z/Y | — |
| Bridge door 3 | 1 | Solid purpleheart | 21.75 × 17.833333 × 0.75 | 552.45 × 452.9667 × 19.05 | Z/X/Y | — |

### H1 Open headboard carcass

8 wood parts. Shop assembly.

| Part | Qty | Material | L × W × T (in) | L × W × T (mm) | Axes L/W/T | Machining |
| --- | ---: | --- | --- | --- | --- | --- |
| H1 Open headboard carcass back | 1 | Walnut plywood | 71 × 57.75 × 0.25 | 1803.4 × 1466.85 × 6.35 | Z/X/Y | — |
| H1 Open headboard carcass top mounting brace | 1 | Walnut plywood | 57.25 × 3 × 0.75 | 1454.15 × 76.2 × 19.05 | X/Z/Y | — |
| H1 Open headboard carcass top cap | 1 | Walnut plywood | 58.75 × 13 × 0.75 | 1492.25 × 330.2 × 19.05 | X/Y/Z | Dado: low Z face; depth 0.25 in / 6.35 mm; width 0.25 in / 6.35 mm along Y; starts 12 in / 304.8 mm from low Y; runs full X. |
| H1 Open headboard carcass bottom | 1 | Walnut plywood | 57.25 × 13 × 0.75 | 1454.15 × 330.2 × 19.05 | X/Y/Z | Dado: high Z face; depth 0.25 in / 6.35 mm; width 0.25 in / 6.35 mm along Y; starts 12 in / 304.8 mm from low Y; runs full X. |
| Headboard purpleheart bed attachment cross brace | 1 | Solid purpleheart | 57.25 × 8 × 0.75 | 1454.15 × 203.2 × 19.05 | X/Z/Y | — |
| H1 Open headboard carcass side 1 | 1 | Walnut plywood | 71.25 × 13 × 0.75 | 1809.75 × 330.2 × 19.05 | Z/Y/X | Dado: high X face; depth 0.25 in / 6.35 mm; width 0.25 in / 6.35 mm along Y; starts 12 in / 304.8 mm from low Y; runs full Z. |
| H1 Open headboard carcass side 2 | 1 | Walnut plywood | 71.25 × 13 × 0.75 | 1809.75 × 330.2 × 19.05 | Z/Y/X | Dado: low X face; depth 0.25 in / 6.35 mm; width 0.25 in / 6.35 mm along Y; starts 12 in / 304.8 mm from low Y; runs full Z. |
| H1 Open headboard carcass purpleheart bottom frame | 1 | Solid purpleheart | 57.25 × 0.75 × 0.75 | 1454.15 × 19.05 × 19.05 | X/Y/Z | — |

### I1 Site-installed top and trim

1 wood parts. Install in room.

| Part | Qty | Material | L × W × T (in) | L × W × T (mm) | Axes L/W/T | Machining |
| --- | ---: | --- | --- | --- | --- | --- |
| Desk top | 1 | Solid walnut | 44.125 × 23 × 1.5 | 1120.775 × 584.2 × 38.1 | X/Y/Z | — |

### D5 Desk right support panel

2 wood parts. Shop assembly.

| Part | Qty | Material | L × W × T (in) | L × W × T (mm) | Axes L/W/T | Machining |
| --- | ---: | --- | --- | --- | --- | --- |
| Desk right walnut plywood support | 1 | Walnut plywood | 29.25 × 22.25 × 0.75 | 742.95 × 565.15 × 19.05 | Z/Y/X | — |
| Desk right support purpleheart face frame | 1 | Solid purpleheart | 29.25 × 0.75 × 0.75 | 742.95 × 19.05 × 19.05 | Z/X/Y | — |

### F1 Bed left rail and ledge

2 wood parts. Shop assembly.

| Part | Qty | Material | L × W × T (in) | L × W × T (mm) | Axes L/W/T | Machining |
| --- | ---: | --- | --- | --- | --- | --- |
| Bed left rail | 1 | Solid walnut | 76 × 8 × 1.5 | 1930.4 × 203.2 × 38.1 | Y/Z/X | — |
| Bed left slat ledge | 1 | Solid purpleheart | 74.5 × 1 × 0.75 | 1892.3 × 25.4 × 19.05 | Y/X/Z | — |

### F2 Bed right rail and ledge

2 wood parts. Shop assembly.

| Part | Qty | Material | L × W × T (in) | L × W × T (mm) | Axes L/W/T | Machining |
| --- | ---: | --- | --- | --- | --- | --- |
| Bed right rail | 1 | Solid walnut | 76 × 8 × 1.5 | 1930.4 × 203.2 × 38.1 | Y/Z/X | — |
| Bed right slat ledge | 1 | Solid purpleheart | 74.5 × 1 × 0.75 | 1892.3 × 25.4 × 19.05 | Y/X/Z | — |

### F3 Bed foot assembly

3 wood parts. Shop assembly.

| Part | Qty | Material | L × W × T (in) | L × W × T (mm) | Axes L/W/T | Machining |
| --- | ---: | --- | --- | --- | --- | --- |
| Bed footboard | 1 | Solid walnut | 57 × 8 × 1.5 | 1447.8 × 203.2 × 38.1 | X/Z/Y | — |
| Bed front left leg | 1 | Solid walnut | 8 × 3 × 1.5 | 203.2 × 76.2 × 38.1 | Z/X/Y | Taper: top X×Y 3 × 1.5 in / 76.2 × 38.1 mm; foot X×Y 2 × 1 in / 50.8 × 25.4 mm. Centered; retain full listed length. |
| Bed front right leg | 1 | Solid walnut | 8 × 3 × 1.5 | 203.2 × 76.2 × 38.1 | Z/X/Y | Taper: top X×Y 3 × 1.5 in / 76.2 × 38.1 mm; foot X×Y 2 × 1 in / 50.8 × 25.4 mm. Centered; retain full listed length. |

### I2 Bed parts - assemble in room

16 wood parts. Install in room.

| Part | Qty | Material | L × W × T (in) | L × W × T (mm) | Axes L/W/T | Machining |
| --- | ---: | --- | --- | --- | --- | --- |
| Bed head rail | 1 | Solid walnut | 54 × 8 × 1.5 | 1371.6 × 203.2 × 38.1 | X/Z/Y | — |
| Bed center slat ledge | 1 | Solid walnut | 74.5 × 3 × 1.5 | 1892.3 × 76.2 × 38.1 | Y/X/Z | — |
| Maple solid bed slat | 14 | Solid maple | 54 × 3.5 × 0.5 | 1371.6 × 88.9 × 12.7 | X/Y/Z | — |

### I3 Shared face frames - fit after installation

6 wood parts. Install in room.

| Part | Qty | Material | L × W × T (in) | L × W × T (mm) | Axes L/W/T | Machining |
| --- | ---: | --- | --- | --- | --- | --- |
| Shared purpleheart stile 1 | 1 | Solid purpleheart | 95.5 × 1.5 × 0.75 | 2425.7 × 38.1 × 19.05 | Z/X/Y | — |
| Shared purpleheart stile 2 | 1 | Solid purpleheart | 95.5 × 1.5 × 0.75 | 2425.7 × 38.1 × 19.05 | Z/X/Y | — |
| Bed bridge purpleheart stile 1 | 1 | Solid purpleheart | 22 × 1.5 × 0.75 | 558.8 × 38.1 × 19.05 | Z/X/Y | — |
| Bed bridge purpleheart stile 2 | 1 | Solid purpleheart | 22 × 1.5 × 0.75 | 558.8 × 38.1 × 19.05 | Z/X/Y | — |
| Far left continuous purpleheart stile | 1 | Solid purpleheart | 95.5 × 0.75 × 0.75 | 2425.7 × 19.05 × 19.05 | Z/X/Y | — |
| Far right continuous purpleheart stile | 1 | Solid purpleheart | 95.5 × 0.75 × 0.75 | 2425.7 × 19.05 × 19.05 | Z/X/Y | — |

### I4 Shared horizontal face frames - fit after installation

4 wood parts. Install in room.

| Part | Qty | Material | L × W × T (in) | L × W × T (mm) | Axes L/W/T | Machining |
| --- | ---: | --- | --- | --- | --- | --- |
| Desk continuous horizontal purpleheart face frame | 1 | Solid purpleheart | 44.125 × 0.75 × 0.75 | 1120.775 × 19.05 × 19.05 | X/Y/Z | — |
| Desk top continuous horizontal purpleheart face frame | 1 | Solid purpleheart | 44.125 × 0.75 × 0.75 | 1120.775 × 19.05 × 19.05 | X/Y/Z | — |
| Bed continuous horizontal purpleheart face frame | 1 | Solid purpleheart | 57.25 × 1.5 × 0.75 | 1454.15 × 38.1 × 19.05 | X/Z/Y | — |
| Bed top continuous horizontal purpleheart face frame | 1 | Solid purpleheart | 57.25 × 0.75 × 0.75 | 1454.15 × 19.05 × 19.05 | X/Y/Z | — |

## Assembly and fit notes

- Carcasses, drawer parts, bridge doors, bed parts, and face-frame strips are individual parts. The current drawer fronts, bridge doors, bed attachment cross brace, and outer bed slat ledges are **purpleheart**, as listed above.
- Shared face frames in I3 and I4 install after the carcasses are aligned. Keep those pieces separate from shop-box dimensions when planning transport.
- Fit the headboard, bridge cabinets, desktop, and bed frame against field measurements. Wall anchoring, hardware selection, fastener layouts, and load ratings are not established by this cut list.
- The previously supplied doorway size was 30 × 80 in / 762 × 2032 mm. Transport clearances for the current 17-assembly arrangement, including approaches and turns, have not been revalidated.
- Ceiling/scribe trim and other unmodeled installation parts are not included. Verify needed allowances before ordering stock.
