# La Montagne Refined Model Notes

This is a cleaner second-pass model for Building Sunlight Simulator. It is still
not a statutory sunlight model.

## What Changed From Rough

- Tower 1 is split into 1A, 1B, and 1C volumes.
- Tower 2 is split into 2A and 2B volumes.
- The podium/clubhouse is lowered and kept as an occluder only.
- Context buildings are reduced to broader, less visually noisy blocks.
- The public `la-montagne.html` entry now opens this refined JSON.

## Remaining Limits

- Footprints are still manually estimated from sales-brochure images.
- Omitted floors are not explicitly skipped.
- Context building heights are placeholders.
- Terrain is represented only by a simple low block.

## URLs

- Refined: `index.html?config=examples/la_montagne_refined.json`
- Rough fallback: `la-montagne-rough.html`
