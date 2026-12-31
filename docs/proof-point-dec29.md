# Proof point - Dec 29-31 2026

For the next conversation with Vic. Everything here is machine-verified; nothing
in it is a human playtest.

## What is live right now

- https://neon-moonbridge-godot-v29.surge.sh/ serves commit `d29f9c26`, published
  Dec 29 20:09 SGT on Vic's word. Re-checked again Dec 31 12:16 SGT: the served
  `index.pck` is still byte-identical to that export (8,341,580 bytes, sha256
  `c24b0b83...`), `index.html` returns 200, nothing has drifted on the host.
- A deploy candidate is ready but **not published**: 88 commits since `d29f9c26`,
  of which 8 are validated improvements and 2 are correctness fixes. Full detail,
  including the export hash, is in `docs/deploy-candidate.md`.
- Nothing ships without Vic's word. No hosting change has been made.

## What a deploy would carry (8 improvements + 2 fixes)

1. Pads answer on the frame the finger lands instead of on release (`3b0625a6`).
2. Phone players stop being told about keys they do not have: in-run hints, the
   guide's opening section, pause and retry cards, the run banner, the status
   strip, the guardian fight's first line and the erase-save warning all name the
   pads on a touch device (`042752e4`, `f4e7c8f6`, `bcfc8f87`, `b6ec3f4d`,
   `3ca20f99`, `69da5eb9`, `21394782`).
3. A corrupt save's impossible Daily date (2026-13-01, 2026-02-30) is rejected, so
   it can no longer hide or fake a streak (`C2408`).
4. A controller's East button now closes every popup the way Escape does,
   including the save warning it used to be stuck on (`C2409`).

Nothing touches balance, speeds, spawns, scoring or art direction, and there is no
save-format change: records, streaks and the story checkpoint carry over.

## Verified on the current tree

- Full regression **120/120**, 0 failed, on `ce54de08` (the last commit that
  touches game code), re-run after the two fixes landed.
- Random-input fuzz across all seven modes re-run Dec 31: no score regressions,
  finite numbers, hearts in range, records written. One expected line: Mission was
  still running at the probe's frame cap, which is the known artifact.
- The device-wording work was rendered before and after at 390x844, 844x390 and
  320x568 - matched pairs, only the instruction line changing, in
  `docs/sprint-shots/c2400b*.png`.
- Story chapter banners at every size and both input layouts: 0 collisions, the
  tightest 10px between the banner and the PATH TO line (`C2400bz`).
- The eclipse-ring status strip and the guardian fight rendered from a real mission
  run, not a forced state (`C2400bp`).
- The live build still matches its deploy (see above).

## Open questions waiting on Vic

1. The 100 validated improvements a day target. Dec 30 closed at 3 counted
   improvements; Dec 31 so far has 4 more, all follow-ups of one class, so the
   audit counts 0 for today. The rate is limited by real defects, not by effort,
   and the codebase's remaining open items are the calls below.
2. Tide Pearl geometry.
3. Festival ribbon restyle.
4. The Story near-miss cue (pay it, acknowledge without points, or leave it).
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
