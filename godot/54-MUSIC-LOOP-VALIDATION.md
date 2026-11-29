# Music loop validation, November 29

The legacy music loop is replaced with a longer original composition. This file records the evidence. No gameplay, scene, input, or deploy change is part of this work.

## What changed

`godot/assets/music.wav` (restored from the baseline sourcepack) is now a 46.08 s original loop instead of the 3.84 s legacy loop. The generator is `godot/tools/compose_music.py`; the rendered WAV is archived in the baseline sourcepack like every baseline asset, so no regeneration is needed for a fresh clone.

## Composition

- 24 bars at 125 BPM in 4/4, four repeats of a 6-bar C-Am-F-G-F-C cycle.
- Pentatonic lead derived from the legacy motif (C-E-D / E-G / D-C-A), with bass and pad layers and a soft bell sparkle at bar starts.
- Seam by construction: the 6-bar cycle repeats exactly, the release tail of bar 24 is folded onto the head, and every bar boundary decays to zero, so the wrap point is continuous.

## Measured evidence

Same asset contract as the legacy file: 22050 Hz mono 16-bit WAV.

| measure | legacy loop | new loop |
| --- | --- | --- |
| length | 3.84 s | 46.08 s |
| RMS level | -30.5 dB | -30.5 dB (normalized to match) |
| peak | -12.1 dBFS | -20.8 dBFS (sustained texture vs percussive clicks; no clipping) |
| DC offset | none | none |
| seam | clicks at wrap | continuous at zero |

Machine listening (ffmpeg astats + spectrograms): the legacy loop reads as sparse clicks repeating every 3.84 s; the new loop shows coherent sustained phrases with the 6-bar harmonic cycle visible. A human listening verdict is not claimed and remains open.

## Baseline sourcepack

- `godot/baseline-sourcepack/` regenerated: 48 base64 chunks (was 38), 11,336,664 encoded bytes, new index.json.
- `godot/assets-manifest.json` music.wav entry updated to the new sha256 and byte length (2,032,172); the legacy URL is kept as provenance but the archived content is now the new loop. The legacy 3.84 s file remains in git history.
- `godot/restore-baseline.py` aggregate caps raised 10,000,000 to 16,000,000; the old caps rejected the larger pack on restore.
- `python3 godot/fetch-assets.py` from a fresh state restores music.wav with the expected hash (verified after repack).

## Automated checks

`godot/test_music_loop.gd` drives the game the same way the other suites do: it instantiates main.tscn and asserts through the game wiring that

- `music_player.stream` is the res://assets/music.wav AudioStreamWAV at 22050 Hz,
- the loop length is between 30 and 90 s,
- music plays when a run starts with sound on, stops on pause, and restarts on resume,
- jump, hurt, bell, and coin cues still load through `sound(kind)` and stay short cues.

Full suite: 76/76 pass on this change (75 existing suites plus this one), Godot 4.7.2 headless.

## Not claimed

- No human listening verdict; final music taste acceptance stays with the user.
- No physical-device performance check.
- No deployment; the public build is unchanged.
