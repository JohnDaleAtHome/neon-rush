# Star-storm finale validation

Mechanic: calming the Guardian (Story level 5, Mission phase 2) opens a
~5-second non-lethal star storm instead of ending the run instantly. The
field is swept, boss attack cues are cleared, the boss freezes, and
engine-authored falling stars (no external assets) rain one lane at a time.
Catching a star scores +10 STARLIGHT; a miss lands and erases harmlessly.
The reunion card (Story) or the mission-complete card (Mission) arrives when
the storm ends. Pause freezes the storm clock.

## Automated evidence (2026-11-29, commit 5b6a259)

- `test_star_storm.gd` PASS: spawner pacing (~14 spawns over 5s, completion
  at 5.0s, invalid-dt guard), finale entry state (run still live, field
  swept, aim/ring cues "none", cue text), star visual structure
  (StarCore/StarPoint/StarTail), catch +10 and counter, harmless miss,
  no damage at hearts=1, pause freezes storm age, Story completion to
  NEW JOURNEY with boss cleared, Mission completion to RETRY RUN.
- `test_guardian_aim.gd` PASS (updated): win now opens the finale; suite
  steps the 5s window before asserting the reunion.
- `test_guardian_feedback.gd` PASS (updated): same finale step-through;
  two-hit windows, cues and single reunion action unchanged.
- `test_pearl_key.gd` PASS (updated): mission win opens the finale, then
  completes with "Mission complete" after the storm.
- `test_ring_exposure.gd` PASS unchanged: natural-flow bots (Story windows
  0/3/5; Mission seed 424242) run through the finale to completion -
  campaign flow reaches and survives the new window, not just targeted
  setups.
- `test_campaign.gd` PASS unchanged: full campaign loop budget absorbs the
  5-second finale.
- Full suite: 80/80 pass on the commit tree (three batches, 26/28/26).

## Rendered evidence

Synthetic captures (SceneTree harness, xvfb): `/tmp/finale-earlyphone.png`,
`/tmp/finale-midphone.png` (390x844) and `/tmp/finale-earlywide.png`,
`/tmp/finale-midwide.png` (1280x720). Inspected pixels: HUD reads
"Guardian 0 / 3", status "THE SKY CLEARS - CATCH THE STARLIGHT", message
"THE SKY CLEARS", progress "CATCH THE STARLIGHT: n"; amber star sparkles
descend the lanes; the frozen Guardian remains visible mid-track; village
street scenery unchanged.

## Limits

- Headless synthetic frames only; no actual-device or deployed-web run
  (no deployment authority).
- Stars are small engine-geometry sparkles; final Chinese-fantasy art
  quality polish stays open with the Month 3 visual pass (same standing
  note as the eclipse-ring bar).
