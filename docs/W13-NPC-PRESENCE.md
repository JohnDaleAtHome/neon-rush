# W13: NPC presence (intermediate)

Plan week 13: Wu Gang, the turtle and Chang'e appear as 3D scene characters,
not only illustrations. Acceptance: rendered scenes. Cutline: illustration
upgrades count as partial delivery.

## Step 1 (2026-11-30): Wu Gang 3D figure
- New scripts/visuals/wu_gang_figure.gd: original stylized woodcutter built
  from primitives (robe, sash, topknot, beard, axe on shoulder). No
  third-party character model, no runtime network.
- Cinnamon Grove kindness encounter (story level 3, beat 2) now stages the
  3D figure beside the trapped firefly at (0.95, 0, 0), turned 18 degrees
  toward the firefly. The flat WuGangWitness Sprite3D and its
  grove_witness.gd illustration module are retired; the change is recorded
  in test_grove_witness.gd and test_kindness_art.gd headers.
- Turtle was already a 3D GLB in the Storm Sea beat (unchanged).
- Chang'e 3D presence: next step.
- Intermediate art; human playability/fun unvalidated; no device performance
  clearance.

## Step 2 (2026-11-30): Chang'e figure + reunion diorama in the finale
- New scripts/visuals/change_figure.gd: original 3D Chang'e from primitives
  (flowing pale robe, cyan glow waist seam and front sashes, hair fall, bun
  with gold hairpin). No third-party character model, no runtime network.
- New scripts/visuals/reunion_scene.gd: floating palace terrace with gold
  rim, cinnamon tree, lanterns, mooncake table, and the three NPCs as 3D
  scene characters (Chang'e, Wu Gang, the existing CC0 turtle GLB).
- begin_finale() stages the diorama ahead of the runner at (3.0, 1.1, -28),
  scale 1.6, through the star-storm; finish_story's clear_encounter retires
  it (story_props membership). The reunion card flow is unchanged
  (test_reunion_card still pins "no extra viewport").
- Fixed TorusMesh orientation on the rim and both figures' waist rings
  (default is already flat; x=90 made them vertical).
- New suite test_reunion_scene.gd pins the staging and cleanup; suite count
  92 -> 93.
- Intermediate art; human playability/fun unvalidated; no device performance
  clearance.
