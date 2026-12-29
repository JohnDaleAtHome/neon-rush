# Proof point - Dec 29-30 2026

For the next conversation with Vic. Everything here is machine-verified; nothing
in it is a human playtest.

## What is live right now

- https://neon-moonbridge-godot-v29.surge.sh/ serves commit `d29f9c26`, published
  Dec 29 20:09 SGT on Vic's word. Re-checked four times overnight: the served
  `index.pck` is still byte-identical to the export (8,341,580 bytes, sha256
  `c24b0b83...40e96`).
- Nothing is queued behind a deploy. Since `d29f9c26` the only files changed
  under `godot/` are `test_daily_ritual.gd` (three counter asserts) and
  `tools/perf_probe.gd` (a re-baselined cap), so the live build is current.
- What a returning player gets: 511 commits since the previous live build
  (`f074efc3`), 143 of them validated improvements.

## Verified on the live build (real Chrome, the deployed build)

| Path | Result | Entry |
| --- | --- | --- |
| A save from the previous build loads | Resume card and picker show the saved chapter, both keys untouched after a reload | C2400y |
| A run finished on the live build | Daily cleared 301m / 902 pts; record survives a reload and shows in THIS BROWSER STATS | C2400z |
| The Daily replay | Two history rows with distinct outcomes, best and streak unchanged, totals counted once per run | C2400aa |
| A mid-run reload | Run lost, save untouched, page comes back playable | C2400ab |
| The midnight rollover | With a local date past midnight and yesterday's clear saved: "Reach 300m for a 2-day streak", START DAILY, picker "DAILY - Day 2 goal" | C2400ak |
| Rotating the phone mid-run | 390x844 to 844x390 and back: HUD, card and pads relaid out, run continues | C2400ao |
| Desktop | 1280x800 menu (two columns) and an in-run Daily both lay out correctly | C2400aq |
| The pause card | Copy, six buttons and the RESUME corner all correct at 390x844 | C2400ar |

## Checked and clean (in-engine and by probe)

- Full regression 116/116 on every tree pushed overnight (19:50, 20:31, 21:13,
  22:10, 23:00, 23:50, 00:40, 01:41, 02:31).
- Random-input fuzz, all seven modes: no score regressions, finite numbers,
  hearts in range, records written. 0 violations (C2400af).
- 25 runs in one session: history capped at 20, counters exact, memory flat
  after the first few runs (C2400am).
- Seven mode switches in one session: right HUD name, no leftover shield, magnet
  or chain (C2400an).
- Daily clear card at 320x568 and 360x640, stats panel with a full 20-run history
  at 320x568: both fit (C2400ac, C2400aj, C2400ad).
- SLIDE pad appears exactly at the sites the guide names (C2400al).
- Run-start hints really does shorten the opening card, 7.0s to 0.1s (C2400ai).
- Probe set regression: all seven probes clean (23:41).

## Open questions waiting on Vic

1. The 100 validated improvements a day target. Dec 29 closed at 26 counted,
   Dec 28 at 46. The rate is limited by real defects now, not by effort.
2. Tide Pearl geometry.
3. Festival ribbon restyle.
4. The Story near-miss cue.
5. Opening teaching card: 7.0s by default, which is 140m of the Daily's 300m
   (C2400ag). "Run-start hints" in Settings already drops it to 0.1s, so the
   question is about the default only.
6. First-load size (C2400ap). The live host sends the game uncompressed: the wasm
   is 39.5 MB and gzips to 10.1 MB (3.9x). First load is about 45.6 MB and would
   be about 17 MB with compression. It is a hosting choice, not a code change -
   the same build boots when served gzipped (verified). Recommended: Cloudflare
   Pages, which compresses the wasm automatically and gives a stable *.pages.dev
   URL, keeping the Surge URL live so old links still work. "Cloudflare in front
   of the same URL" is not available: the game has no custom domain, only a Surge
   subdomain.

## What this does not claim

No human playtest has happened since the deploy. These checks prove the build
works, not that it feels right.
