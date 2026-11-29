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
