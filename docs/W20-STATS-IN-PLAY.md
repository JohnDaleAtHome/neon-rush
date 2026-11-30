# W20 - Stats in play (Apr 13-19)

Plan line: "Personal bests surfaced during runs instead of buried in menus; slip room for the month." Acceptance: suites + pixels.

## Audit outcome
The HUD already showed the best SCORE during endless runs; distance/treats/time bests were menu-only, and nothing marked the moment a run passed the old record.

## What W20 adds
- Run-start best capture: `run_best_at_start` records the mode's stored best when a run starts, so mid-run comparisons survive `record_endless_attempt` raising the record at the end.
- In-run NEW BEST flash: the first frame the run score passes the stored best, `check_new_best()` posts "NEW BEST!" to the status channel for 1.6s. Once per run, and never on a first-ever run (no stored best).
- Enriched HUD best line: "Best 1240 - 380m" (score + distance) instead of score alone. Verified to fit inside the HUD chip at 390x844.
- Completion marker: the run-complete beat appends "(NEW BEST)" to the Best line when this run set the record.

## Evidence
- `test_stats_in_play.gd` (new, suite 100): flash fires once and only with a prior best, first-ever run stays quiet, HUD line carries both bests, completion beat marks only a true record.
- Pixels (/downloads): mochi-w20-hud-390x844.png (enriched HUD fits at 390 width), mochi-w20-newbest-390x844.png (in-run NEW BEST flash).
- Full regression: 100/100 (5 batches 20/19/20/21/20, logs /tmp/w20_r1..r5).

## Review fixes (Dec 1, post-acceptance)
- The status panel (story_back) spanned the status strip, message and progress lines as one rect, so a one-line flash like "NEW BEST!" grew a tall mostly-empty box down to the progress line. The strip now has its own fitted backing (status_back) and story_back covers only the message/progress lines. Covered by new assertions in test_stats_in_play.gd (strip backing hugs one line; story_back starts below the strip backing).

## Limits
- Machine-QA only: nobody has played the feel of the flash timing (1.6s) on a device.
- The flash shares the status channel with pickup feedback and guardian messages, so a simultaneous guardian telegraph wins the line; the completion marker still records the record.
- Story mode uses its own record path; the marker covers modes that flow through finish_run (endless, daily, chase, mission).
- No device-performance clearance; HUD text only, no new draw work.
