# W14: per-world music (intermediate)

Plan week 14: variations of the 46-second loop's motifs per moon, same
machine-checked loudness and loop standards as the 29 Nov track.
Acceptance: audio QA.

## What shipped
- tools/compose_world_music.py renders one loop per story moon from the base
  track's material (same chord cycle, pentatonic lead vocabulary), varying
  tempo, register, phrase order, timbre, bell pitch and pad width:
  meadow 125 BPM (= the base track, byte-identical, keeps music.wav),
  dunes 112 / -2 semitones, grove 121 flute lead, sea 132 driving,
  comet 118 / -4 semitones, palace 108 ceremonial.
- tools/qa_music.py machine-checks every loop: mono 16-bit 22050 Hz,
  30..90 s, RMS -30.5 dBFS (tolerance 0.2 dB), peak under -12 dBFS,
  seam step within 1.5x the p95 per-sample delta. All six pass (meadow via
  the existing music.wav).
- main.gd apply_music() selects the moon loop per story level in
  start_level(); non-story modes keep the base loop.
- New suite test_world_music.gd pins format + per-level wiring + non-story
  fallback; suite count 93 -> 94.

## QA results (tools/qa_music.py)
- music.wav (meadow): 46.08 s, rms -30.50, peak -20.76, seam 123 / p95 356
- music_dunes.wav: 51.43 s, rms -30.50, peak -21.01, seam 98 / p95 273
- music_grove.wav: 47.60 s, rms -30.50, peak -20.11, seam 158 / p95 282
- music_sea.wav: 43.64 s, rms -30.50, peak -21.30, seam 88 / p95 347
- music_comet.wav: 48.81 s, rms -30.50, peak -20.90, seam 119 / p95 242
- music_palace.wav: 53.33 s, rms -30.50, peak -20.98, seam 177 / p95 446

Also fixed: duplicated finale banner text (guardian_feedback flash removed;
message + progress lines carry the finale). Human listening check open;
machine QA only.
