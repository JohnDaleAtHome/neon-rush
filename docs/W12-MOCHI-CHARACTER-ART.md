# W12 Mochi character art validation (Nov 30, intermediate)

Scope: plan week 12, "Mochi final character art: resolve the approved concept
(face, ears, jacket, pendant) in the playable model. Acceptance: rendered
review." Concept reference: docs/concept-art/mochi-main-character.webp.

## What changed (runtime, no GLB or animation edits)

- New `scripts/visuals/mochi_ear_flow.gd`: a SkeletonModifier3D attached to the
  playable rig by `MochiVisual.create()`. After the AnimationPlayer each frame
  it sweeps Ear1/Ear2/Ear3 (L/R) by staged rotations (0.55/0.68/0.82 rad about
  the rig X axis), tipping the ears back toward the concept's flowing
  swept-back silhouette. All 14 animation clips keep their own ear motion; the
  sweep is additive on top of each clip's pose.
- `test_mochi_geometry.gd` now asserts the modifier is attached and active and
  that one modification pass moves every ear bone's basis backward, with a
  clear accumulated swing at Ear3 (delta > 0.5 in basis_y.z).

## Concept coverage assessment (rendered review)

- Face: large turquoise irises, small pink nose, curved smile, cheek tufts and
  forelock already match the concept closely (v35-v54 baked work). No change.
- Ears: now swept back with staged curl; visible flowing back in the gameplay
  rear view. The concept's very long hair-like ear volume is only
  approximated by rotating the existing shorter ear meshes; true flowing
  length remains a baked-geometry gap.
- Jacket: dark open jacket, magenta/cyan trim, bunny badge, straps and panels
  present (v54). Matches the concept's open-jacket read.
- Pendant: jade-green glowing crescent on a cord, close to the chest (v54).
  Matches the concept.

## Evidence

- Review renders (800x800, Idle at 0.6s, front / three-quarter / side):
  mochi-w12-a0/a35/a90 (attached to the parent report).
- Gameplay rear-view frames at all four sizes (390x844, 1280x800, 844x390,
  360x640): ears flow back cleanly, no head or scarf clipping observed at
  gameplay scale; w12-game-*.png.
- Suites: test_mochi_geometry, test_mochi_material_options, test_shadow_offer,
  test_visual_integration pass; full 92-suite regression via
  tools/run_tests.py in three batches (30+31+31), fresh logs.

## Honest limits

- Intermediate, not final-art acceptance: fur grain, sparkle speckles and the
  concept's very long flowing ear volume are not reproduced; the sweep is a
  pose change on existing short ear meshes.
- Headless suites verify the modifier math only when invoked directly;
  rendered captures are the behavioral evidence (modifiers run in the render
  loop, not in headless processing).
- Human art acceptance and physical-device checks remain open, as before.
