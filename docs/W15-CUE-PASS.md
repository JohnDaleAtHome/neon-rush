# W15: cue pass (intermediate)

Plan week 15: pickup, checkpoint and guardian-phase cues. Acceptance: audio QA.

## New cues (tools/compose_cues.py, original synthesis, 22050 Hz mono 16-bit,
## all under 2.0 s, rendered at -16 dBFS peak)
- piece.wav (0.9 s): rising chime when a bridge piece is banked (checkpoint).
- star.wav (0.7 s): high twinkle on starlight catch in the finale.
- guardian_hit.wav (1.1 s): low clang on guardian hit (was the reused coin).
- shield_open.wav (0.6 s): rising two-note ready when the shield opens.
- bolt_warning.wav (0.65 s): urgent double ping on guardian aim warning.
- ring_telegraph.wav (1.4 s): low swell on eclipse ring telegraph.
- finale_start.wav (1.8 s): bell arpeggio when the star-storm begins.
Existing coin (pickup), bell (checkpoint retry), jump and hurt are unchanged.

## QA (tools/qa_cues.py)
Contract per cue: mono 16-bit 22050 Hz, under 2.0 s, peak under the -11.5 dBFS
cue ceiling (legacy bell.wav already sits at -11.94 and is not re-mastered),
RMS above -40 dBFS, faded edges so rapid retriggers do not click. All 7 new
cues and the 4 legacy cues pass.

## Wiring (scripts/main.gd)
piece on bridge-piece banked; star on starlight catch; guardian_hit on
guardian hit; shield_open when the shield opens; bolt_warning on aim warning;
ring_telegraph on eclipse telegraph; finale_start in begin_finale.
New suite test_cue_pass.gd pins loading, playback through sound() and wiring;
suite count 94 -> 95.

Human listening check open; machine QA only.
