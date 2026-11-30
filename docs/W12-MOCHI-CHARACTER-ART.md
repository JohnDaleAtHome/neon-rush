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

## v57 repair pass (2026-11-30, intermediate)
- Ear asymmetry root-caused: (1) v56 bake reused the LEFT ear chain direction for both sides; (2) v56 bake read JOINTS_0 as uint8 though it is uint16 and edited only primitive 0 of 18; (3) the Idle animation pose holds the ears asymmetrically and the v56 runtime sweep composed on top of it.
- Re-bake from clean backup: per-side mirrored chain directions, correct uint16 joints, world->mesh-space delta transform, fur surfaces only (Bunny_Main/Bunny_Secondary/Belly_Fur prims; eyes, mouth, nose, jacket excluded), dominant-ear-joint selection. 3205 verts, max move 0.226 world units.
- Ear flow modifier v57: ear poses rebuilt from the rig REST chain (animated head pose x ear rests) with a shared sweep 0.62/0.78/0.95 plus a small symmetric sway; both ears now match in length and sweep in front/3-quarter/side renders.
- Lapel: Neon_Trim emission 1.3 -> 0.45 total; thin cyan trim lines remain (authored concept-matched circuit trim; concept art shows glowing cyan/magenta trim across the jacket).
- Scarf: concept art confirms a flowing dark scarf with cyan circuit lines is part of the design. Restoration as a proper cloth volume is planned; surfaces remain hidden (transparent override) until then.
- Note: Godot headless script runs use the import cache; GLB edits require --import before captures (a stale cache made earlier post-bake renders show pre-bake geometry).
- Regression: 92/92 suites (batches 30/31/31, fresh logs). mochi suites re-verified after the trim change.
- Renders: mochi-w13m-a0/a35/a90 (800x800), mochi-w13n-a35 (post-trim-softening). Gameplay rear-view recaptures at 390x844/1280x800 pending next run.
- Still intermediate art; human playability/fun unvalidated; no device performance clearance.

## v58 repair pass (2026-11-30, intermediate)
- Eye speckle fix: v57's bake selection (ear-dominant verts) also moved face-region fur-shell verts, which are skinned to ear bones in this rig, dragging shell fragments across the eyes. v58 adds a chain-distance guard (skinned rest position within 0.15 of the ear chain polyline, computed with proper joint-world @ inverse-bind-matrix transforms). 510 verts move; eye surfaces and face shell untouched. Eye close-up render is clean.
- Bake script synced: tools_build_lengthen_ears.py now contains the final selection logic (per-side mirrored directions, uint16 joints, mesh-space delta transform, fur-only prims, chain-distance guard).
- Scarf: concept art confirms the scarf is part of the design; the v56 transparent-removal override is reverted and the scarf shader override is restored (test_mochi_material_options.gd reverted to expect the ShaderMaterial on Scarf_*). A GLB-baked cross-section curl for real cloth volume is pending; a vertex-shader curl attempt had no visible effect because the ribbon has too few vertices across its width.
- Regression: 92/92 (30/31/31, fresh logs; batch 2 re-run after the material-options test update).
- Renders: mochi-w13p-a0/a35/a90 + mochi-w13p-eye (eye fix), mochi-w13q-eye (final close-up), mochi-w13q-a90 (scarf restored). Gameplay rear-view recaptures pending next run (capture script needs recreation).
- Still intermediate art; human playability/fun unvalidated; no device performance clearance.

## v59 repair pass (2026-11-30, intermediate)
- Ear-root shards fixed: bake delta now uses a smoothstep falloff (full inside 0.10 of the ear chain, zero at 0.18) instead of a hard cutoff; front view ear roots blend cleanly.
- Scarf cloth volume in progress: tools_build_curl_scarf.py bakes a cross-section curl (edges lift 0.09 world) plus a length droop (0.16 world at tip) into Scarf_Navy/Scarf_Seam, computing offsets in world space via per-vert blended skinning matrices and PCA-derived length/across axes (UV axes do not match geometry). Verified numerically in the GLB (tip moves 0.16 world), but the side render still reads plank-like: the PCA length sign likely anchored the droop at the neck instead of the tip. Next: anchor s at the end nearest the neck/head joint and re-render.
- Regression re-run and gameplay rear recaptures still pending.
- Still intermediate art; human playability/fun unvalidated; no device performance clearance.

## v60 repair pass (2026-11-30, intermediate)
- Ear-root falloff widened (full inside 0.06, zero at 0.22) to clear the remaining root shards.
- Scarf: droop anchored at the neck end (PCA length axis oriented away from the Neck joint); solidify pass (tools_build_solidify_scarf.py) appends underside primitives (offset 0.025 world, flipped normals, shared skinning accessors) to Scarf_Navy/Scarf_Seam; side view now shows a layered cape with a visible hem instead of a zero-thickness sheet.
- Gameplay capture script recreated at scripts/capture_gameplay.gd (never previously committed); rear-view captures at 390x844 and 1280x800 on story level 6 (Guanghan Palace), hearts pinned, ~160 frames.
- Full regression pending this commit; will re-run before the next report.
- Still intermediate art; human playability/fun unvalidated; no device performance clearance.
