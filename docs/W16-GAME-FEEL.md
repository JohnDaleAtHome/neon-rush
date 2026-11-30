# W16 — Game feel + perf buffer

## What landed
- `feel_allowed()` gate: all game-feel effects are OFF under the light quality setting or reduced motion. When gated, shake is zeroed and the camera is pinned to its base position.
- Hit-stop: hurt and guardian hits drop `Engine.time_scale` to 0.05 briefly (0.08s / 0.06s) and restore it via an ignore-time-scale timer, guarded against overlap.
- Burst particles: `spawn_burst()` pops a small cluster (7-14) of emissive sphere chips from the player, capped at 6 concurrent bursts, 0.65s life, velocity + light gravity, fade-out by scale.
- Camera shake: decaying random offset around `FEEL_CAMERA_BASE` (0, 4, 8.5); every shake assignment is individually gated (found and fixed an unconditional-shake bug in testing).
- Wiring: hurt = red burst + shake 0.5 + hit-stop 0.08; guardian hit = gold burst + shake 0.35 + hit-stop 0.06; dew pickup = small cyan burst; starlight = gold burst; bridge piece banked = gold burst + shake 0.2.

## Evidence
- `test_game_feel.gd`: gating under light mode (no bursts, no shake, camera pinned), burst lifecycle (spawn, age, retire, node freed), hit-stop restore, camera settle after shake decay, and a relative frame budget (with-effects < warm baseline x1.5 + 2ms). llvmpipe frame times are noisy, so the budget is relative to a warmed baseline, never absolute — see inline comment.
- Frames: mochi-w16-feel-1280x800.png (red hurt burst), mochi-w16-feel-gold-1280x800.png (gold burst variant). Burst visuals are small emissive chips; in the slow llvmpipe capture environment (~3fps) they were photographed near-spawn because real-time aging races the render.

## Perf
- Machine-measured only (headless llvmpipe). No device clearance. Relative budget holds in the suite; absolute frame times on real hardware are unvalidated.

## Limits
- Feel tuning (chip size, shake magnitude, hit-stop length) is untested by any human hand on a device.
- No GPUParticles used; bursts are plain MeshInstance3D chips to stay cheap on the light path (they simply don't spawn there).
