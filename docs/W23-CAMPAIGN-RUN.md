# W23 - Recorded campaign run (May 4-10)

Plan line: "A natural, unassisted playthrough of all six levels and the reunion, closing the oldest open acceptance gap. Conditional on participant availability; automated playthroughs and scored sessions carry development regardless." Acceptance: recorded run when available.

## What this is (and is not)
This is a DETERMINISTIC BOT RECORDING, not a human playthrough. The human version stays open for Vic whenever he wants it; per the plan it is not a prerequisite for anything. The bot is the skilled-profile natural-flow player from test_difficulty_matrix.gd: it reads the track, steers to pickups, jumps/slides/dodges hazards and fights the Guardian through the same input_action path a player uses. No cheats, no state edits, no god mode.

## The run (Dec 1)
- Seed 104729, story mode from level 0, fresh journey, 390x844, rendered (llvmpipe).
- Completed all six levels and reached the reunion beat (NEW JOURNEY) in 172.6 simulated seconds with ZERO deaths and zero hearts lost.
- Timeline: Meadow complete 9.7s, Silver Dunes + piece 1 at 14.7s, Cinnamon Grove + piece 2 at 44.8s, Storm Sea + piece 3 at 75.8s, Shadow Comet + piece 4 at 107.8s, Guanghan Palace + piece 5 at 140.9s, Guardian down and reunion at 172.6s.
- Event log: docs/w23-campaign-run.json. Timelapse: /downloads/mochi-w23-campaign-timelapse.mp4 (87 frames, one per 2 sim-seconds, 12fps, 7s).
- Harness: godot/tools/campaign_record.gd, reproducible: xvfb-run Godot --rendering-driver opengl3 --resolution 390x844 -s tools/campaign_record.gd -- <frames_dir> <log_path>.

## Relationship to existing coverage
Completion was already asserted by test_difficulty_matrix.gd (3 profiles x 3 seeds, story + mission). W23 adds the recorded artifact: frames and an event log that a human can review to see the campaign is genuinely playable end to end, not just asserted.

## Limits
- Bot skill ceiling: a frame-aware bot finishing with zero hits proves the campaign is beatable, not that it is fun or fairly tuned for humans. The delayed/erratic profiles in the difficulty matrix bound input imperfection; human fun remains Vic's call.
- Frames are 1-per-2-sim-seconds; the timelapse is a summary, not footage of every moment.
- llvmpipe rendering; no device-performance statement.
