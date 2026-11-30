# W17 — Daily run ritual

## What landed
- New DAILY mode (mode_names + menu OptionButton entry). A short seeded challenge on the endless ruleset: one hit ends the run, same as the other endless modes.
- Seeded layout: `daily_seed()` = hash of the local date (YYYY-MM-DD); `start_level()` reseeds `rng` with it in daily mode, so the hazard stream is identical all day and changes tomorrow.
- Goal: 300m (DAILY_GOAL). Crossing it ends the run with "Daily ritual cleared", records `stats["daily"]` (best/distance/treats/runs via the shared endless record path) and stamps `stats["daily_last_date"]`.
- Progress label: "DAILY MM-DD - x / 300m" during the run; HUD shows DAILY score/distance/best.
- No story gating: daily is selectable from the menu regardless of story progress; a test asserts story stats are untouched by a daily run.
- World choice: daily runs in the Meadow world (index 0) instead of the bare void world (-1) the other endless modes use. Judgment call: the daily is the game's recurring ritual and should look dressed; mission mode already used world 0. Other endless modes unchanged.

## Evidence
- `test_daily_ritual.gd`: daily selectable; same-date re-seed reproduces the identical entity stream (guarded runner, 240 frames, compared twice); normal endless is not pinned to the daily seed; crossing the goal ends the run and records date + stats; story stats untouched.
- Frame: mochi-w17-daily-1280x800.png — daily run at 186/300m in the meadow with the DAILY banner and HUD.

## Limits
- Seeded layout is deterministic per device-local date; timezone differences mean "today's seed" differs across regions. No server-side shared daily (no spending/backend authority).
- "Play" acceptance is machine-level only: suites + scripted runs. No human has played the daily.
