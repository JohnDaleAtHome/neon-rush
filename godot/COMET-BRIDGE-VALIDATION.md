# W8: collapsing star bridges (Shadow Comet chase)

Source-only work. No deployment or actual-device clearance.

Plan File week 8 (Jan 19-25): "Collapsing star bridges in the chase". STORYLINE.md
level 5 obstacle list names collapsing star bridges alongside comet debris and
shadow hands. This is a mechanics change, not visual variety.

## Mechanic

New chase hazard kind `bridge` (story level 4 and chase mode, 1-in-4 kind roll
alongside low/tall/beam). An authored star-plank spans the full track (dark
comet-stone deck, five gold star inlays, cyan edge rails, all original
geometry, no external art). It cracks (star inlay flicker) from z -14 and
collapses at z -6, tipping away and leaving a full-width gap. Contact rule:
harmless while whole; once collapsed, a grounded runner in ANY lane is caught
- only a timed jump clears it. This differs from every existing kind: low and
beam are single-lane vertical checks, tall is a lane dodge; the bridge removes
the lane-dodge option, which is the chase's "never break stride" rhythm.

Cue: amber JUMP at deck height, consistent with the jump action palette.

## Files

- `scripts/visuals/comet_bridge.gd`: build/warn/collapse, pure geometry.
- `scripts/visuals/comet_bridge_anim.gd`: warn flicker and collapse tip/sink.
- `scripts/main.gd`: kind roll (chase/story L4 only), size 5.6x0.14x1.6 at
  center lane, collapsed/warned metas, scroll-loop warn/collapse triggers,
  full-width contact rule (z-window only, lane-independent), cue mapping,
  decorate_hazard branch.
- `test_comet_bridge.gd`: 60 seeded spawns (all four kinds occur), authored
  node structure, cue text+color, recursive rotation-aware bounds envelope
  (x ±2.85, y ±0.15, z ±0.81), warn-before-collapse order, grounded hit after
  collapse, airborne clear, chase-mode spawn coverage.
- `test_difficulty_matrix.gd`: skilled/delayed/erratic bots now answer a
  collapsed bridge with the same timed jump used for lows (reaction window
  0.45*speed). Before this, the new mechanic drove skilled seed 2 to 4 deaths
  and delayed seed 0 to a checkpoint retry; after, all floors hold
  (skilled story NEW JOURNEY 0 deaths, missions RETRY RUN, delayed/erratic
  story NEW JOURNEY).

## Validation

- test_comet_bridge: OK.
- test_difficulty_matrix: OK after bot update (exact failure-then-pass above).
- Full suite list re-split 23/22/22/22 (89 suites including the two new W8
  suites); all executed. test_hud_telemetry and test_pearl_key pass serially.
  test_grove_visual, test_sea_visual, test_palace_visual, and
  test_reference_environment fail in this headless environment at clean HEAD
  245fd09 as well (environment-sensitive, not a W8 regression).
- Pixel frames pending (capture job exceeds the current run window); will
  follow with frames from the chase warn/gap sequence.
