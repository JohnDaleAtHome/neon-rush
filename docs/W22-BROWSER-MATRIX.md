# W22 - Browser matrix (Apr 27-May 3)

Plan line: "Chromium, Safari-class and Firefox-class rendering checks." Acceptance: matrix evidence.

Honesty note: the only live browser engine available to this work is Chromium (cloud Chrome). Safari and Firefox rows are requirements analysis, not live checks, and say so. The live smoke ran against the DEPLOYED v84 build (the public URL), not current W12-W22 code - current code cannot run in any browser without a deployment, which stays gated.

## Matrix

| Browser class | Evidence | Result |
| --- | --- | --- |
| Chromium (Chrome 156, cloud browser, hardware WebGL2) | Live smoke of deployed v84 (Dec 1) + historical v46-v84 measurements (ANGLE) | PASS: engine boots, progress bar clears, menu renders and is interactive; renderer "ANGLE (NVIDIA L40S, OpenGL 4.5.0)", WebGL 2.0 (OpenGL ES 3.0 Chromium), canvas 1920x993. Screenshot: /downloads/cloud-browser-20261201-024547.png |
| Safari-class | Analysis only, no live engine | WebGL2 is supported since Safari 16 (2022); the export is single-threaded WASM (`variant/thread_support=false`), so no cross-origin-isolation (COOP/COEP) headers are needed - the classic Safari blocker does not apply. No live claim. |
| Firefox-class | Analysis only, no live engine | Firefox supports WebGL2 since 51 (2017); single-threaded WASM again avoids the isolation requirement. No live claim. |

## What the matrix conclusion depends on (pinned by suite 102)
The analysis holds only while the Web export stays: single-threaded WASM, no GDExtension, Compatibility (WebGL2) renderer. `test_web_export_compat.gd` reads `export_presets.cfg` and fails if any of those drifts, so a preset change trips the matrix conclusion instead of silently invalidating it.

## Gaps (stated, not filled)
- No live Safari or Firefox rendering check exists anywhere in reach; filling that needs a real device (Vic's phone is the natural Safari check) or a browser service, neither authorized here.
- The Chromium smoke covers the deployed v84 build. Re-running it against current code requires the W24 release decision.
- Gameplay interaction was not exercised in the live smoke (read-only scope): boot + menu render only.
