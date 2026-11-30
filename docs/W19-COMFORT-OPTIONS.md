# W19 - Comfort options (Apr 6-12)

Plan line: "Colorblind-safe cues, reduced motion, left-handed layout." Acceptance: option tests.

## Audit outcome
Two of the three plan items already existed; the audit confirmed and locked them under tests:
- Reduced motion already gates the W16 game feel: `feel_allowed()` (not light AND not reduced_motion) guards hit-stop, camera shake, and pickup/hurt bursts; `reduced_motion()` also drives animator freeze, gate effects and orb spin.
- Left/right hand layout already shifts the whole touch-control cluster (LEFT/JUMP/SLIDE/RIGHT/FIRE) in `adapt_layout`, width-clamped for narrow screens.
- Color cues were never the sole signal: every hazard carries a text action word (JUMP/SLIDE/DODGE), color is a pre-read redundancy.

## What W19 adds
- `hazard_color(kind)`: single palette source for hazard bodies and their action-word cue labels. All spawn sites now route through it (run spawn, eclipse ring event, level hazard spawns, add_cue).
- New persisted option `cbsafe` (default off) + "Colorblind-safe hazards" CheckButton in SETTINGS next to the other toggles. Old saves merge defaults, so the key appears as false for existing players.
- Safe palette derived from Okabe-Ito: low/bridge yellow `f0e442`, beam sky blue `56b4e9`, tall vermillion `d55e00`; the three kinds stay mutually separable under the common color-vision deficiencies.
- Palette applies to newly spawned hazards (live for seconds); no retroactive recolor of already-spawned bodies.

## Evidence
- `test_comfort_options.gd` (new, suite 99): reduced-motion gating (no burst, no hit-stop, shake forced to zero), hand option cluster placement (center/left/right thirds vs viewport width), palette remap (defaults vs Okabe-Ito set, mutual distinctness, cue label color comes from hazard_color on a live spawned hazard).
- Full regression: 99/99 (5 batches 20/19/19/21/20, logs /tmp/w19_r1..r5).

## Limits
- Palette choice is machine-checked for distinctness, not human-validated by colorblind players; Vic or a tester with color-vision deficiency should eyeball it.
- Toggle applies to new spawns only (hazards live seconds, so in practice it takes effect immediately).
- No device-performance clearance; option changes are color/layout only, no new draw work.
