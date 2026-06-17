# La Montagne Rough Model Notes

This is a first-pass, non-statutory sunlight model for Building Sunlight
Simulator.

## Source Images Used

- Layout plan: user image set `402F5848.../2-...jpg` and `EE1869BD.../2-...jpg`
- Tower 2 floor plans: user image set `402F5848.../3-...jpg` through `8-...jpg`
- Tower 2 section/elevation: user image set `402F5848.../9-...jpg` and `10-...jpg`
- Tower 1 floor plans: user image set `EE1869BD.../3-...jpg` through `8-...jpg`
- Tower 1 section/elevation: user image set `EE1869BD.../9-...jpg` and `10-...jpg`

Local copies of the key reference images are stored under:

- `examples/la_montagne_sources/layout_plan_tower1_phase.jpg`
- `examples/la_montagne_sources/layout_plan_tower2_phase.jpg`
- `examples/la_montagne_sources/tower1_standard_floor.jpg`
- `examples/la_montagne_sources/tower2_standard_floor.jpg`
- `examples/la_montagne_sources/tower1_section.jpg`
- `examples/la_montagne_sources/tower2_section.jpg`
- `examples/la_montagne_sources/tower1_elevation.jpg`
- `examples/la_montagne_sources/tower2_elevation.jpg`

## Modelling Assumptions

- Coordinates are approximate metres, manually estimated from the layout plan.
- `northAngle` is set to `0` because the layout plan north arrow is broadly plan-up.
- Tower 1 and Tower 2 are modelled as simplified extruded footprints.
- Tower 1 and Tower 2 are both set to 43 floors with an approximate 140 m total height.
- Omitted floors noted on the cross-section are not explicitly skipped in this first version.
- Blue Coast, La Marina, Southland, Police School Road low blocks, podium/clubhouse,
  and Nam Long Shan slope are placeholder occluders.
- Surrounding building heights are rough placeholders and need official confirmation.

## Best Next Improvements

1. Replace the hand-estimated footprints with traced polygons from the editor.
2. Confirm official tower/podium/top-roof heights in mPD.
3. Add more accurate surrounding building footprints and heights.
4. Tune unit counts and split directions for Tower 1 and Tower 2.

## Quick Open URL

With the local server running, open:

`http://127.0.0.1:8123/index.html?config=examples/la_montagne_rough.json`

The default public entry now points to `examples/la_montagne_refined.json`.
