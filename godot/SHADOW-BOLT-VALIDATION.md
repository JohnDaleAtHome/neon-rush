# Guardian aimed shadow-bolt art

Checked November 29, 2026. Source checkpoint only, not deployed.

## Change

The Story Palace aimed hazard launched by the Guardian's lane-snapshot warning
now uses an original engine-authored shadow bolt instead of the generic low
block body documented as placeholder in GUARDIAN-AIM-VALIDATION.md.

`godot/scripts/visuals/shadow_bolt.gd` builds the bolt from primitives and
emissive materials only: a flattened ink-dark core, an upright purple eclipse
rim matching the guardian's closed-window ring, two warm amber eyes echoing
the guardian mask, and two trailing ink wisps. No external art, no network
resource, no paid asset. Rejected dart artwork remains excluded; this is the
storyline's "shadow bolts" read as the guardian's own lunar darkness, not a
projectile dart.

Visual only, in line with GUARDIAN-ART.md's precedent: the low-hazard
envelope, lane targeting, warning timing, pickup RNG, hit feedback, the
two-hit window, Story 3 HP / Mission 4 HP and the JUMP cue are unchanged.
`update_guardian_aim` calls the bolt builder where it previously called the
generic low decorator; Mission behavior and other worlds are untouched.

## Checks and limits

- New suite `test_shadow_bolt.gd` verifies the aimed hazard carries the bolt
  parts (BoltCore/BoltRim/BoltEye/BoltWisp), emissive eclipse-purple rim, the
  unchanged JUMP cue, and that a player staying in the aimed lane still takes
  exactly one hit. PASS.
- Existing suites `test_guardian_aim.gd`, `test_guardian_feedback.gd`,
  `test_guardian_inflight_hud.gd`, `test_guardian_pickups.gd`,
  `test_hazard_cues.gd`, `test_cue_scale.gd` and `test_eclipse_mask.gd` all
  PASS on the changed tree: aimed timing, warning semantics, feedback
  priority, pickup parity and guardian art are unchanged.
- Full 76+1 suite verification runs with the rest of the tree; the fresh-clone
  workflow (fetch-assets.py restore) is unchanged, no asset changes.
- Actual rendered frames were inspected at 390x844 and 1280x720 under software
  rendering: the bolt reads clearly mid-flight and near the runner in the
  aimed lane, the BOLT RELEASED banner and JUMP cue stay readable alongside
  it, and the Han-street scene is unaffected. Synthetic capture script kept
  out of the committed tree, matching prior practice.
- Software-rendered captures are not physical-device, other-browser or
  performance acceptance. Human fun/fairness and the deploy decision remain
  open as recorded in PORT-STATUS.md.

## Reproduce

From the repository root, restore assets as ASSET-RECOVERY.md describes,
import, then:

```
python3 godot/tools/run_tests.py --godot /path/to/godot --logs /tmp/neon-tests-bolt \
  test_shadow_bolt.gd test_guardian_aim.gd test_guardian_feedback.gd \
  test_guardian_inflight_hud.gd test_guardian_pickups.gd \
  test_hazard_cues.gd test_cue_scale.gd test_eclipse_mask.gd
```
