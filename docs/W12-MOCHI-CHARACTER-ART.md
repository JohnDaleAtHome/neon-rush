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

## v56 repair pass (2026-11-30, intermediate)
- Baked ear lengthening: 601 ear vertices extended in mochi.glb (max move 0.226); ears read long in front/3-quarter/side renders.
- Runtime ear-flow sweep raised to 0.75/0.92/1.10 on top of baked geometry; ears visibly sweep back in front and 3-quarter views.
- Scarf removed: Scarf_Navy/Scarf_Seam surfaces get a fully transparent override (was a flat dark ribbon with cyan edge in 3/4 and side renders). Proper cloth/cape volume deferred.
- Jacket Neon_Trim emission energy 1.3 -> 0.7 to tame lapel stripe glow artifacts.
- Fur shell scissor threshold raised (0.50+layer*0.11 -> 0.62+layer*0.08) to cut speckle noise at fur edges and ear tips.
- test_mochi_material_options.gd updated: Scarf_* now assert transparent hidden override; Bunny_Jacket keeps ShaderMaterial assertion.
- Regression: 92/92 suites pass (batches 30/31/31, fresh logs).
- Review renders: mochi-w12g-a0/a35/a90 (800x800). Gameplay rear-view recaptures pending next run.
- Still intermediate art; human playability/fun unvalidated; no device performance clearance.
