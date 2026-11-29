# Week 3 tuning pass: readability margins measured as invariants

The roadmap's Week 3 difficulty/tuning pass owns the first-pass ring
cadence/travel numbers from Week 2 (and the star-storm catch geometry).
Rather than tuning by feel, this pass measures the margins a player
actually gets on the live scene and holds them as suite invariants. The
current constants all clear the bars, so no numbers changed; the suite now
guards the margins against future regressions.

## Measured on the live scene (commit at test_tuning_margins.gd addition)

- Jump height band (height >= 0.65, the ring-clear threshold): 0.50s wide.
  Floor for the invariant: 0.40s.
- Ring launch-to-arrival time at fight speed: 1.41s Story, 1.21s Mission.
  Floor: 1.0s. Telegraph itself is 1.2s (floor 1.0s) and never launches
  into an open shield window.
- Bot ring-crossing heights on the patient natural-flow fights: Story min
  0.90, Mission min 1.21, against the 0.65 judgment line. Suite floor for
  every recorded crossing: 0.75. Both fights complete (Story to NEW
  JOURNEY, Mission to RETRY RUN with hearts remaining, seed 424242).
- Star-storm catch geometry: catchable window 0.22s per star (floor
  0.15s), read-ahead 1.88s from spawn visibility (floor 1.5s). Stars are
  always catchable from their own lane (worst lane jitter 0.8 < 1.3 gate);
  misses stay harmless.

## Suite

`test_tuning_margins.gd` (PASS, deterministic across repeat runs):
constant floors for telegraph/duration/spawn pacing, live jump-band
measurement, full Story and Mission patient-bot fights recording every
ring-crossing height, and a live star-storm catch-window and read-ahead
measurement. Adjacent suites (ring_exposure, campaign, star_storm) pass
unchanged.

## Outcome and limits

No tuning changes were needed: every measured margin clears its floor
with room. Ring cadence/travel constants stand. Margins are bot- and
physics-measured on the headless scene; there is still no human-fun,
device, or deployed-web clearance.

## Unit 2: playthrough-data baseline (test_difficulty_data.gd)

The natural-flow bot plays the full six-level Story campaign (seed 104729,
patient Guardian fight windows 0/3/5) and the full Mission (seed 424242,
fight windows 0/3/4/6) while per-level clear steps, hits, deaths and
jump-clear points are recorded. Measured baseline:

- Story: zero deaths, NEW JOURNEY. Per level (60fps steps): L0 885 (dew
  collection), L1 1803, L2 1863, L3 1923 (1 hit), L4 1983, L5 1902
  (patient fight through ring windows 2 and 5 plus the star-storm finale;
  40 jump points = 2 ring clears).
- Mission: completes to RETRY RUN with 2 hearts left; 1 hit, 3826 steps.

Asserts hold the regression floor: Story completion with zero deaths,
per-level step ceilings with headroom, Mission completion with hearts
remaining. Any future retune is validated against this dataset. Limits:
competent-bot data only; no human-fun or device clearance.
