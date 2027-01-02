# Weekend proof - audited sprint evidence for the Sunday 19:55 SGT send

<!-- AUTO:cutoff -->
Prepared Saturday Jan 2 2027, 11:58 SGT. Numbers refreshed 02:29 SGT at commit
`dbf378b8`, with `git ls-remote` confirmed equal to HEAD at the moment of counting. Every
count here is of the tree at that commit: the evidence commit that carries this refresh is
the one commit after it and is not counted. The cutoff is refreshed once more immediately
before the 19:55 send. Nothing in this document is a human playtest.
<!-- /AUTO:cutoff -->

## How these numbers are produced

One counter: `docs/tools/sprint-count-audit.py`. It refuses to run unless remote
`main` equals HEAD, reads the pushed log, and prints per SGT day `raw` (commits whose
subject carries `[improve]`), `validated` (raw minus exclusions - commits that were
reverted or carried wrong content), `counted` (validated minus follow-ups, per the
parent's Dec 26/28 counting rule: a commit that only completes, extends or rewrites an
already counted player-facing change is real work but not a second improvement), and
`evidence` (the `[sprint]` commits that carry the log, probes and shots).

Reproduce any day with:

    TZ=Asia/Singapore git log --since='YYYY-MM-DD 00:00 +0800' \
      --until='YYYY-MM-DD+1 00:00 +0800' --format='%s' | grep -c '^\[improve\]'

and the audited figures with `python3 docs/tools/sprint-count-audit.py`.

## Totals since the sprint opened (Dec 10 2026 23:59:59 SGT)

| What | Count |
| --- | --- |
<!-- AUTO:totals -->
| Commits pushed to `main` | **5,258** |
| `[improve]` commits | 2,319 |
| `[sprint]` evidence commits (log, probes, shots, docs) | 2,835 |
| **Counted improvements** (conservative reading, used in this send) | **2,265** |
| Counted by the audit script as it stands | 2,269 |
<!-- /AUTO:totals -->

The four-commit difference is Dec 31: the script counts five improvements that day,
and four of them are one class (removing key names from phone strings), which the
counting rule treats as a single improvement plus follow-ups. The conservative figure
is the one this document leads with; the script's own number is given so the two can be
reconciled.

## Per day, as the audit prints it

<!-- AUTO:perday -->
| Day (SGT) | raw | validated | counted | 100th counted at |
| --- | --- | --- | --- | --- |
| Dec 11 | 129 | 127 | 127 | 17:29:28 |
| Dec 12 | 115 | 112 | 112 | 21:47:45 |
| Dec 13 | 136 | 136 | 136 | 17:15:46 |
| Dec 14 | 139 | 139 | 139 | 17:08:23 |
| Dec 15 | 132 | 132 | 132 | 18:11:25 |
| Dec 16 | 123 | 117 | 117 | 20:52:18 |
| Dec 17 | 134 | 133 | 133 | 18:10:49 |
| Dec 18 | 137 | 137 | 137 | 17:40:07 |
| Dec 19 | 136 | 136 | 136 | 17:41:37 |
| Dec 20 | 138 | 137 | 137 | 17:36:12 |
| Dec 21 | 135 | 133 | 133 | 17:35:10 |
| Dec 22 | 134 | 134 | 134 | 17:33:16 |
| Dec 23 | 125 | 125 | 125 | 17:10:52 |
| Dec 24 | 148 | 148 | 148 | 16:32:29 |
| Dec 25 | 110 | 106 | 106 | 21:22:29 |
| Dec 26 | 131 | 129 | 123 | 19:09:34 |
| Dec 27 | 113 | 113 | 107 | 20:55:05 |
| Dec 28 | 62 | 62 | 46 | - |
| Dec 29 | 30 | 29 | 26 | - |
| Dec 30 | 4 | 4 | 4 | - |
| Dec 31 | 5 | 5 | 1 | - |
| Jan 1 | 0 | 0 | 0 | - |
| Jan 2 | 6 | 6 | 6 | - |
| Jan 3 (to 02:29) | 0 | 0 | 0 | - |
<!-- /AUTO:perday -->

Dec 31 is the one row where this document and the script differ: the script's
follow-up list has not been extended for the four phone-string commits that repeat one
class, so it prints 5 counted that day and 2,269 in total. Read as follow-ups, the day
is 1 and the sprint total is 2,265, which is the figure this send uses - and the Dec 31
row above shows that 1, not the script's 5, so the per-day column adds up to the
headline.

## Against the 100-a-day target, by week

The target is counted improvements per sprint day, so the comparison has to be counted
improvements against the days elapsed, not raw commits. Raw commits are kept beside it
because they show the volume of work behind the count.

<!-- AUTO:weekly -->
| Week (Mon-Sun, SGT) | Sprint days elapsed | Counted improvements | Target (100/day) | Commits pushed | `[improve]` commits |
| --- | --- | --- | --- | --- | --- |
| Dec 11-13 (partial week) | 3 | 375 | 300 | 823 | 380 |
| Dec 14-20 | 7 | 931 | 700 | 1,900 | 939 |
| Dec 21-27 | 7 | 876 | 700 | 1,915 | 893 |
| Dec 28-Jan 3 (in progress, cutoff Sat 02:29) | 7 | 83 | 700 | 620 | 107 |

**This week is at 83 counted improvements against 700 for the seven sprint days elapsed, and it will not reach the target by Sunday midnight.**
<!-- /AUTO:weekly -->

The reason is in the record: the
parent moved this agent to hourly cycles on Dec 30 because the game was clean and the
remaining work waits on Vic's decisions, which took the daily rate from 100+ to a
handful; and game code was frozen on Jan 1-2 until the deploy pin was built. Weeks one
to three cleared their targets with room and are in the table above; the shortfall is
this week's, and it is not smoothed over here.

## This weekend so far (Jan 2-3)

<!-- AUTO:weekend -->
- 5 commits by 02:29 Saturday: 0 counted improvements, 5 evidence.
<!-- /AUTO:weekend -->
- `961f19b8` - a guide section jump lands with air above the heading instead of flush
  against the frame (measured 0.0px -> 10.0px, all ten sections at three sizes,
  mutation-checked test).
- `71dc388d` - a thumb left resting on the screen owned the swipe gesture until it
  lifted, so the other thumb's swipe did nothing at all; the owner now hands the gesture
  over after 200ms of stillness (measured lane 1 -> 1 before, 1 -> 0 after, five probe
  cases, mutation-checked test).
- `e4f73cf7` - the tap-to-jump band reserved the bottom 140px for a pad row that swipe
  mode does not show; the reserve now follows the pads (390x844 band 408px -> 528px,
  844x390 band 96px -> 192px, button mode unchanged, mutation-checked test).
- `8185df1d` - a phone was still told to press Space: ten hints carry arrow glyphs the
  touch wording transform never matched, and a pause card rebuilt from the card's own
  Settings skipped the transform entirely (measured "Low blocks: swipe up or Space."
  before, "Low blocks: swipe up." after; matched shots in `docs/sprint-shots/`,
  mutation-checked test).
- `57fff429` - the guardian pause card's fire advice kept "Tap FIRE or press F" on a
  phone, and the capitalised "Swipe up or Space" retry line missed the transform
  ("Shield open: lined up. Tap FIRE or press F." -> "… Tap FIRE."; matched shots,
  mutation-checked).
- `60dd9644` - the Settings section jump landed its heading flush against the scroll
  frame (0.0px at three sizes); it now lands 10px down, the same fix the guide got in
  `961f19b8` (matched shots, mutation-checked).
- The evidence: the deploy pin built and verified, the pck-hash portability
  correction, the file-by-file comparison of the live and candidate packages, the
  deploy check turned into two tested commands, and a two-finger gesture fuzz (840
  random sequences across all seven modes, 0 violations).

## Suite status

**130/130 passing, 0 failed**, Jan 3 02:25-02:29 SGT, full run in three batches on this
tree. The suite has grown from 103 tests on Dec 11 to 130 today; the newest are
`test_pad_drag.gd`, `test_touch_targets.gd`, `test_how_to_play_touch_order.gd`,
`test_slide_pad_scope.gd`, `test_guide_jump_landing.gd`, `test_resting_handover.gd`,
`test_tap_band.gd`, `test_touch_hint_glyphs.gd`, `test_touch_key_audit.gd` and
`test_settings_jump_landing.gd`.

## What is live, and what is staged

- Live: `d29f9c26`, published Dec 29 20:09 SGT at
  https://neon-moonbridge-godot-v29.surge.sh/ - served pck still byte-identical
  (8,341,580 bytes, sha256 `c24b0b83...`), re-fetched and hashed again Jan 2 16:20 SGT.
- Staged, not published: the deploy pin `bb7a58aa` in its own tree
  (`docs/deploy-pin.md`), 313 packaged files, of which 310 are byte-identical to live
  and the three that differ are the compiled scripts `main.gdc`, `how_to_play.gdc` and
  `hud_theme.gdc`.
- Main is ahead of the pin: the sprint resumed improvements on Jan 2 at the parent's
  decision, so HEAD is not what a deploy would ship. At this cutoff main carries three
  counted improvements past the pin (`961f19b8`, `71dc388d`, `e4f73cf7`, `8185df1d`,
  `57fff429`), each
  suite-green and probe-validated but not yet driven in the exported artifact.

## Rendered evidence - what the screenshots show

Every pair below is the same screen at the same size, before and after, or live
against candidate. All are in `docs/sprint-shots/`.

**The two live defects the staged build fixes (live against candidate)**

- `c2400ct-live-banner-390x844.png` / `c2400ct-candidate-banner-390x844.png` - a phone
  player is told "Bales: JUMP/Space." on the live build; the candidate says
  "Bales: JUMP."
- `c2400cu-live-pad-held-390x844.png` / `c2400cu-candidate-pad-held-390x844.png` - with
  the RIGHT pad visibly held, the live runner has not moved; the candidate's has. The
  lane change waits for the thumb to lift on live, not on the candidate.

**The device-wording work, matched pairs at 390x844**

- `c2400bi-touch-hint-390x844.png` / `c2400bi-desktop-hint-1280x800.png` - in-run hints.
- `c2400bm-pause-touch-390x844.png` / `c2400bm-pause-desktop-390x844.png` - the pause card.
- `c2400bm-retry-touch-390x844.png` / `c2400bm-retry-desktop-390x844.png` - the retry card.
- `c2400bn-banner-touch-390x844.png` / `c2400bn-banner-desktop-390x844.png` - the run banner.
- `c2400bp-strip-touch-390x844.png` / `c2400bp-strip-desktop-390x844.png` - the status strip.
- `c2400bq-guardian-intro-touch-390x844.png` / `-desktop-` - the fight's opening line.
- `c2400bs-erase-warning-touch-390x844.png` / `-desktop-` - the one warning guarding a
  destructive press.
- `c2400bk-guide-touch-first-390x844.png` / `c2400bk-guide-keyboard-first-1280x800.png` -
  the guide opens on TOUCH for a phone, KEYBOARD & CONTROLLER for a keyboard.

**Today's improvement**

- `c2400dj-guide-jump-before-390x844.png` / `c2400dj-guide-jump-after-390x844.png` - the
  chosen heading against the frame edge, then with 10px of air above it.

**The shipped artifact doing real work**

- `c2400dd-artifact-picker-open-390x844.png` and
  `c2400dd-artifact-daily-not-cleared-390x844.png` - a Daily run played to its card in
  the export, with the run written to storage (98m, 197 pts, history row and records
  updated).
- `c2400dc-artifact-chapter-clear-390x844.png` - the Meadow chapter cleared end to end
  in the export.
- `c2400cc-artifact-before-gesture-390x844.png` / `-after-press-and-slide-` - the
  pad-owns-its-finger fix holding in the exported build.
- `c2400ce-candidate-desktop-run-1280x800.png` and `-pause-` - the same artifact at
  desktop size.
- `c2400dk-tablet-story-768x1024.png` and `-tablet-chase-` - a tablet in a run.
- `c2400ca-stats-landscape-top-844x390.png` / `-bottom-` - the stats sheet in landscape.

## Honest notes a reader should have

1. **Dec 31 counts 5 in the audit, and this send uses 1.** Four of those five commits
   are the same class - removing key names from phone strings - and the counting rule
   treats them as follow-ups. The script's hand-maintained follow-up list has not been
   extended for that day, so it prints 2,269; the headline figure here is the
   conservative 2,265.
2. Two Dec 30 commits (`bcfc8f87`, `042752e4`) come from the parallel agent and the
   script flags them "unmatched" because they are logged under that agent's entries
   rather than a `## C...` heading of this agent's log. They are counted.
3. The 100-a-day target was met or nearly met on every full day from Dec 11 to Dec 27.
   Since Dec 30 the cadence is hourly by the parent's decision, and the day counts are
   single digits. That is a decision about supply, not effort: the codebase has been
   swept for three weeks and what remains are calls that belong to Vic.
4. No human playtest has happened since the Dec 29 deploy. Every claim here is machine
   verification: suites, probes with measured values, and screenshots inspected
   directly.
