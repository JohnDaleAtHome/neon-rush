# Proof point - Dec 29 2026 to Jan 1 2027

For the next conversation with Vic. Everything here is machine-verified; nothing
in it is a human playtest.

## What is live right now

- https://neon-moonbridge-godot-v29.surge.sh/ serves commit `d29f9c26`, published
  Dec 29 20:09 SGT on Vic's word. Re-checked Jan 1 05:17 SGT: all seven files the
  page needs return 200, and the served `index.pck` is still byte-identical to
  that export (8,341,580 bytes, sha256 `c24b0b83...`). Nothing has drifted.
- A deploy candidate is ready but **not published**: 109 commits since `d29f9c26`,
  of which 9 are validated improvements and 2 are correctness fixes. Full detail,
  including the export hash, is in `docs/deploy-candidate.md`.
- A deploy would replace exactly two things: the pck (sha256 `48e92466...`) and one
  `fileSizes` number in index.html. The wasm, the JS, the splash image and both
  worklets are byte-identical to what the host already serves, so they stay
  cached. A changed pck is fetched whole, not by its difference: a returning
  player re-downloads the new pck, 8,344,796 bytes (3,216 more than the one they
  have), and nothing else. No warm-cache transfer size has been measured.
- Nothing ships without Vic's word. No hosting change has been made.

## What a deploy would carry (9 improvements + 2 fixes)

1. Pads answer on the frame the finger lands instead of on release (`3b0625a6`).
2. Phone players stop being told about keys they do not have: in-run hints, the
   guide's opening section, pause and retry cards, the run banner, the status
   strip, the guardian fight's first line and the erase-save warning all name the
   pads on a touch device (`042752e4`, `f4e7c8f6`, `bcfc8f87`, `b6ec3f4d`,
   `3ca20f99`, `69da5eb9`, `21394782`).
3. A thumb that lands on a movement pad and slides no longer moves the runner
   twice: the pad owns the press, and the swipe handler waits for a finger that
   starts anywhere else (`ac089699`). Found by measuring the gesture, fixed, and
   confirmed in the exported build at 390x844.
4. A corrupt save's impossible Daily date (2026-13-01, 2026-02-30) is rejected, so
   it can no longer hide or fake a streak (`C2408`).
5. A controller's East button now closes every popup the way Escape does,
   including the save warning it used to be stuck on (`C2409`).

Nothing touches balance, speeds, spawns, scoring or art direction, and there is no
save-format change: records, streaks and the story checkpoint carry over.

## Verified on the current tree

- Full regression **122/122**, 0 failed, on `73a6f5cc` (Jan 1 05:19 SGT). The two
  suites added since the last version of this page are `test_pad_drag.gd` (the
  pad-owns-its-finger rule, mutation-checked) and `test_touch_targets.gd` (every
  visible button at least 40px and inside the canvas, on six screens plus a live
  run, at three sizes).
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
- 840 random touch gestures across all seven modes: 0 violations of lane range,
  hearts range, finite numbers, monotonic score, popup count or pad visibility
  (`C2400cj`).
- Every cue the Guardian fight, Chase, Shadow Comet, Mission and the Daily put on
  screen was collected by playing them and held against HOW TO PLAY: nothing is
  unexplained (`C2400ck`, `C2400cl`, `C2400cm`).
- The candidate was booted at both ends of the deploy check - 390x844 phone (menu,
  run, a real press-and-slide) and 1280x800 desktop (Enter starts, Escape pauses,
  and the hints read "Bales: JUMP/Space." there against "Bales: JUMP." on the
  phone) (`C2400ce`).

## Open questions waiting on Vic

1. The 100 validated improvements a day target. Dec 31 closed at 1 counted
   improvement (the pad-drag fix) against 5 `[improve]` commits, the rest being
   follow-ups of a class that counted once; Jan 1 has none so far. The rate is
   limited by real defects, not by effort - three weeks of sweeps have left the
   codebase clean enough that the remaining open items are the calls below.
2. Tide Pearl geometry.
3. Festival ribbon restyle.
4. The Story near-miss cue (pay it, acknowledge without points, or leave it).
5. Opening teaching card: 7.0s by default, which is 140m of the Daily's 300m
   (C2400ag). "Run-start hints" in Settings already drops it to 0.1s, so the
   question is about the default only.
6. First-load size - **corrected Jan 1, and the correction shrinks this question.**
   The earlier note here said the host sends the game uncompressed and that a
   first load costs about 45.6 MB. That is wrong. Measured this morning in Chrome
   with the cache disabled, counting bytes actually transferred: a cold first load
   is **17.4 MiB** - the wasm 10,196,581 bytes on the wire (39.5 MB raw, gzipped
   3.9x), the pck 7,919,924 (8.3 MB raw), the JS 69,555, the splash 21,724 and the
   page itself 2,446. `curl -D -` confirms it: Surge answers every one of those
   files with `content-encoding: gzip` and `vary: Accept-Encoding`.
   So compression is already happening and Cloudflare Pages would not buy the
   3.9x that was claimed. The caching question is measured too: a second visit from
   the same profile with the cache live transfers **3,346 bytes** - the page itself
   plus 304 revalidations of the wasm, the pck, the JS and the splash. Nothing is
   re-downloaded on a normal return. A return right after a deploy fetches the new
   pck in full, about 7.9 MB gzipped, because a changed file is fetched whole.
   If the revalidation traffic is worth changing, it is a hosting choice, not a
   code change, and the same build boots either way.

## What this does not claim

No human playtest has happened since the deploy. These checks prove the build
works, not that it feels right.
