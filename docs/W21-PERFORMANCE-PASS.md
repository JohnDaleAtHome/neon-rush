# W21 - Performance pass (Apr 20-26)

Plan line: "Frame budget enforced at phone sizes; emulated checks plus any real-device time you choose to give." Acceptance: perf data.

Scope note: everything here is emulated and machine-measured (headless Godot 4.7.2, opengl3 on llvmpipe, 390x844). No real-device time, no deployed-build measurement - those need Vic's device or a deployment, both outside this work's authority. Absolute frame times under llvmpipe are meaningless, so the budget caps per-frame draw calls and primitives.

## Measured data (Dec 1, docs/w21-render-measurements.json, 20 frames per sample, warmed)

| Scenario | Draw calls mean (p95) | Primitives mean (p95) |
| --- | --- | --- |
| Meadow | 282 | 222k |
| Dunes | 79 | 58k |
| Grove | 128 | 68k |
| Sea | 109 | 58k |
| Comet | 126 | 40k |
| Palace | 260 | 74k |
| Meadow, light quality | 60 | 23k |
| Daily run, busy (hazards on track) | 279 | 226k |

Read: the meadow is the heaviest world (festival + meadow dressing), still about a third of the historical deployed build's 880 draw calls / 297k triangles measured in a real browser at the same size (docs/v84-browser-render-measurements.json). The light-quality option cuts the meadow to 60 calls / 23k primitives (4.7x / 9.5x reduction) - the quality escape hatch works.

## Budget enforcement (two halves)
- Rendered: `tools/perf_probe.gd` measures the table above and exits nonzero on breach. Caps: 360 calls / 280k primitives per world at full quality, 80 / 30k for light meadow, 360 / 290k for busy daily (measured + ~25%). Re-run rendered (xvfb) whenever scenery or props change; it refuses to pass with zero counters (catches accidental --headless runs).
- Headless (in the batch suite): `test_render_budget.gd` (suite 101) enforces the structural drivers - per-world prop caps (measured + 15%) and the light-mode stripping ratio - since the dummy renderer reports zero counters in CI.

## Findings and actions
- No world breaches the budget; no optimization was needed this pass. The meadow is the outlier vs other worlds but lean against the historical browser numbers.
- The light-quality option is the documented fallback for weaker phones and now has measured evidence.

## Limits
- Emulated only: no statement about real frame rates on Vic's phone. Real-device time remains Vic's to give, per the plan.
- llvmpipe frame times are noisy and were not used; budgets cap draw calls and primitives only.
- p95 over 20 frames; longer sessions could surface GC or spawn spikes not seen here.
