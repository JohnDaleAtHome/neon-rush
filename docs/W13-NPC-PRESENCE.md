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
