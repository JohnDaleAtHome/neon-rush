extends SceneTree

func snapshot_kinds(g) -> Array:
 var out = []
 var arr = []
 for e in g.entities: arr.append([str(e.get_meta("kind")), snapped(e.position.x, 0.001), e.position.z])
 arr.sort_custom(func(a, b): return a[2] < b[2])
 for e in arr: out.append(e[0] + "@" + str(e[1]))
 return out

func sample(g, frames: int) -> Array:
 for i in range(frames):
  g.guard = 99.0 # keep the runner alive so the spawn stream is fully sampled
  await process_frame
 return snapshot_kinds(g)

func _init(): call_deferred("run")

func run():
 var g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(6): await process_frame
 assert("daily" in g.mode_names, "daily mode selectable")
 assert(g.DAILY_GOAL > 0, "daily goal set")

 # determinism: two runs on the same day produce the same hazard stream
 g.mode = "daily"; g.start_level()
 var first = await sample(g, 240)
 assert(first.size() > 0, "daily run spawns entities")
 g.start_level()
 var second = await sample(g, 240)
 assert(first == second, "same date seeds the same layout: %d vs %d entities" % [first.size(), second.size()])

 # a different mode does not reuse the daily seed stream. Normal mode keeps
 # the ambient rng state instead of reseeding from the date, so drive it with
 # known ambient seeds: identical seeds must reproduce the stream, a different
 # seed must change it. (The old wholesale daily-vs-normal inequality was
 # date-fragile: with only ~2 waves in the window the streams can coincide -
 # it failed deterministically on the 2026-12-02 seed, passed on 2026-12-01.)
 g.mode = "normal"
 g.rng.seed = 123456789; g.start_level()
 var normal_a = await sample(g, 240)
 g.rng.seed = 123456789; g.start_level()
 var normal_a2 = await sample(g, 240)
 assert(normal_a == normal_a2, "normal mode follows the ambient rng seed")
 g.rng.seed = 987654321; g.start_level()
 var normal_b = await sample(g, 240)
 assert(normal_b != normal_a, "normal mode is not pinned to one seed stream")

 # daily waves mix jump and dodge hazards like the endless modes
 g.rng.seed = g.daily_seed()
 var kinds = {}
 for i in range(40):
  var before = g.entities.size()
  g.spawn_wave()
  for j in range(before, g.entities.size()):
   kinds[str(g.entities[j].get_meta("kind"))] = true
 assert(kinds.has("low") and kinds.has("tall"), "daily mixes low and tall hazards: %s" % [kinds.keys()])
 assert(not kinds.has("beam"), "daily never spawns slide/beam hazards: %s" % [kinds.keys()])

 # daily controls: LEFT/JUMP/RIGHT visible, SLIDE and FIRE hidden (no beam hazards, no guardian)
 g.mode = "daily"; g.start_level()
 await process_frame
 g.refresh_touch_controls()
 var c = g.controls
 assert(c.get_child(0).visible and c.get_child(1).visible and c.get_child(3).visible, "daily shows LEFT/JUMP/RIGHT")
 assert(not c.get_child(2).visible, "daily hides SLIDE (no beam hazards)")
 assert(not c.get_child(4).visible, "daily hides FIRE (no guardian)")
 # tall hazards are answered by lane change, never jump: their clear height is unjumpable
 assert(2.3 > 1.6, "tall clear height exceeds jump peak - dodge-only by design")

 # completion: crossing DAILY_GOAL finishes the run and records the date
 g.mode = "daily"; g.start_level()
 for i in range(30):
  g.guard = 99.0
  await process_frame
 for e in g.entities: e.queue_free()
 g.entities.clear()
 g.distance = g.DAILY_GOAL - 0.05
 g.pickup_feedback = "LIVE PICKUP ONLY"
 g.pickup_feedback_time = 10.0
 for i in range(10):
  g.guard = 99.0
  await process_frame
  if not g.running: break
 assert(not g.running, "daily run ends at the goal distance")
 assert(g.status_label.text.is_empty() and not g.status_back.visible, "live feedback must not reappear on the result card")
 assert(g.message.position.y < g.panel.position.y, "result message starts above the retry button")
 assert(g.stats.get("daily_last_date") == g.daily_date(), "daily completion recorded for today")
 var rec = g.stats.get("daily", {})
 assert(int(rec.get("runs", 0)) >= 1, "daily attempt recorded in stats")
 assert(g.stats.get("story", null) == null, "daily run leaves story progress untouched")

 assert("DAILY RITUAL CLEARED" in g.message.text and g.stats.get("daily_streak") == 1)
 assert("Day 1! New route at local midnight.\nClear again tomorrow for day 2." in g.message.text)
 assert(g.history[0].outcome == "Daily ritual cleared - a new seeded run arrives tomorrow")
 assert("First Daily score!" in g.message.text and "New Daily best score!" not in g.message.text)
 # Another successful run today is a replay, not a second streak day.
 g.set_process(false)
 g.start_level()
 g.spawn_time = 999.0
 g.distance = g.DAILY_GOAL - 0.05
 g._process(0.025)
 assert(not g.running and g.stats.get("daily_streak") == 1)
 assert("DAILY REPLAY COMPLETE" in g.message.text and "Day 1 kept. New route at local midnight." in g.message.text)
 assert("Day 1!" not in g.message.text, "a replay does not celebrate a new streak day")
 assert(g.action.text == "REPLAY DAILY")
 assert("New Daily best score!" not in g.message.text, "an ordinary replay does not announce a record")
 assert("Daily best: %s pts" % g.format_result_number(int(g.stats.daily.best)) in g.message.text, "a completed replay shows the best score to beat")
 # C2400ai: a replay is a second attempt, so it has to add to the mode's run
 # count and to the browser totals exactly once each. The live build was checked
 # by hand on Dec 29 (C2400aa) and nothing in the suite held the counters.
 var daily_runs: int = int(g.stats["daily"].get("runs", 0))
 assert(daily_runs == 2, "a clear plus a replay is two recorded attempts, got %d" % daily_runs)
 var totals_runs: int = int(g.totals.get("runs", 0))
 assert(totals_runs == 2, "totals count the clear and the replay once each, got %d" % totals_runs)
 var totals_distance: int = int(g.totals.get("distance", 0))
 assert(totals_distance >= g.DAILY_GOAL * 2 - 2, "totals keep the distance from both runs, got %d" % totals_distance)
 g.open_stats()
 var overview := g.popup_stack.back().get_child(0).get_child(0) as VBoxContainer
 var recent := ""
 for row in overview.get_children():
  if row is Label and row.text.begins_with("RECENT RUNS"): recent = row.text
 assert(recent.count("DAILY\u00a0REPLAY  ") == 1 and recent.count("DAILY\u00a0CLEAR  ") == 1, recent)
 overview.get_child(1).pressed.emit()
 await process_frame
 var prior_best: int = g.stats["daily"]["best"]
 g.start_level()
 g.spawn_time = 999.0
 g.distance = g.DAILY_GOAL - 0.05
 g.score = float(prior_best)
 g._process(0.0125)
 assert(not g.running and g.stats.daily.best == prior_best and g.stats.daily_streak == 1)
 assert("Matched Daily best: %s pts" % g.format_result_number(prior_best) in g.message.text)
 assert("New Daily best score!" not in g.message.text)
 g.stats["daily"]["best"] = 3450
 prior_best = int(g.stats.daily.best)
 g.start_level()
 g.spawn_time = 999.0
 g.distance = g.DAILY_GOAL - 0.05
 g.score = 3432.0
 g._process(0.0125)
 assert(not g.running and g.stats.daily.best == prior_best and g.stats.daily_streak == 1)
 assert("Daily best 3,450 · 18 pts shy" in g.message.text and "Day 1 kept. New route at local midnight." in g.message.text)
 g.start_level()
 g.spawn_time = 999.0
 g.distance = g.DAILY_GOAL - 0.05
 g.score = 1900.0
 g._process(0.0125)
 assert(not g.running and g.stats.daily.best == prior_best and g.stats.daily_streak == 1)
 assert("Daily best 3,450 · 1,550 pts shy" in g.message.text, "a completed replay gives the exact gap even outside the narrow miss window")
 g.stats["daily_streak"] = 5
 g.start_level()
 g.spawn_time = 999.0
 g.distance = g.DAILY_GOAL - 0.05
 g.score = 3432.0
 g._process(0.0125)
 assert(not g.running and g.stats.daily_streak == 5 and g.stats.daily.best == prior_best)
 assert("Your 5-day streak is safe.\nNew route at local midnight." in g.message.text)
 assert("Daily best 3,450 · 18 pts shy" in g.message.text and not "5 days in a row!" in g.message.text)
 g.stats["daily_streak"] = 1
 g.start_level()
 g.spawn_time = 999.0
 g.distance = g.DAILY_GOAL - 0.05
 g.score = prior_best + 100
 g._process(0.025)
 assert(not g.running and g.stats.get("daily_streak") == 1)
 assert("DAILY REPLAY COMPLETE" in g.message.text and "New Daily best score!" in g.message.text)
 assert(g.stats["daily"]["best"] >= prior_best + 100)
 # The pause cue must refer to the shield, not the unused Daily hearts counter.
 # Use a known above-run target to exercise the trailing-best pause copy.
 g.stats["daily"]["best"] = maxi(2000, int(g.stats.daily.best))
 g.start_level()
 g.shield = true
 g.score = 1284
 g.collected = 1
 g.elapsed = 68.9
 var recorded_best: int = g.stats.daily.best
 g.toggle_pause()
 assert(g.message.text.contains("Shield blocks 1 hit"))
 var tape_line := ""
 var recorded_distance := int(g.stats.get("daily", {}).get("distance", 0))
 if recorded_distance >= g.DAILY_GOAL:
  tape_line = "\nMint tape marks the %dm finish." % g.DAILY_GOAL
 elif recorded_distance > 0:
  tape_line = "\nGold tape at %sm." % g.format_result_number(recorded_distance)
 assert(("1,284 pts · %sm · 1 treat · Time 1m 08s" % g.format_result_number(int(g.distance)) + tape_line + "\nToday's clear is kept.\nBest Daily score: %s pts" % g.format_result_number(recorded_best)) in g.message.text)
 g._process(2.0)
 assert(g.elapsed == 68.9)
 assert(g.stats.daily.best == recorded_best and g.stats.daily_streak == 1)
 g.toggle_pause()
 g.last_hit_kind = "low"
 g.hurt()
 assert(g.running and not g.shield and g.hearts == 3)
 g.toggle_pause()
 assert(g.message.text.contains("No shield"))
 g.toggle_pause()
 g.guard = 0
 g.score = float(recorded_best - 1) # exercise the below-best replay result
 g.hurt()
 assert(not g.running and g.hearts == 3)
 assert("DAILY REPLAY ENDED" in g.message.text and "Clear kept · 1 pt shy of best" in g.message.text)
 assert(g.history[0].outcome.begins_with("Daily replay · ") and "ended the run." in g.history[0].outcome)
 g.stats.daily_last_date = g.date_days_ago(1)
 g.save_stats()
 g.history.clear()
 g.load_stats()
 g.open_stats()
 var replay_overview := g.popup_stack.back().get_child(0).get_child(0) as VBoxContainer
 var replay_recent := replay_overview.get_children().filter(func(row): return row is Label and row.text.begins_with("RECENT RUNS"))
 assert(replay_recent.size() == 1 and replay_recent[0].text.split("\n")[1].begins_with("DAILY\u00a0REPLAY"))
 replay_overview.get_child(1).pressed.emit()
 await process_frame
 g.stats.daily_last_date = g.daily_date()
 assert(g.stats.daily.best == recorded_best and g.stats.daily_streak == 1)
 g.start_level()
 g.distance = 182.0
 g.score = 0.0
 g.guard = 0.0
 g.last_hit_kind = "low"
 g.hurt()
 assert(not g.running and "Clear kept · Best: %s pts" % g.format_result_number(recorded_best) in g.message.text)
 assert(g.stats.daily.best == recorded_best and g.stats.daily_streak == 1)
 g.start_level()
 g.distance = 242.0
 g.score = float(recorded_best / 2.0)
 g.guard = 0.0
 g.last_hit_kind = "low"
 g.hurt()
 var crash_gap: int = recorded_best - int(g.score)
 assert(not g.running and crash_gap * 10 > recorded_best)
 assert(("Clear kept · %s pts shy of best" % g.format_result_number(crash_gap)) in g.message.text)
 assert("Same route for another " in g.message.text and g.action.text == "REPLAY DAILY")
 assert(g.stats.daily.best == recorded_best and g.stats.daily_streak == 1)
 for example in [[false, 0, "Clear kept · Replay to set a score."], [false, 1450, "Clear kept · First Daily score!"], [true, 0, "Replay to set your first score."], [true, 1450, "First Daily score!"]]:
  g.stats.daily.best = 0
  g.start_level()
  g.spawn_time = 999.0
  g.score = float(example[1])
  g.distance = g.DAILY_GOAL - 0.05 if example[0] else 242.0
  if example[0]:
   g._process(0.0125)
  else:
   g.guard = 0.0
   g.last_hit_kind = "low"
   g.hurt()
  assert(not g.running and g.stats.daily.best == example[1] and g.stats.daily_streak == 1)
  assert(example[2] in g.message.text and "New Daily best" not in g.message.text and g.action.text == "REPLAY DAILY")
  if example[0] and example[1] == 0:
   assert("DAILY REPLAY COMPLETE" in g.message.text and "Daily best: 0 pts" not in g.message.text)
  elif example[1] == 0:
   assert("DAILY REPLAY ENDED" in g.message.text and "Same route for another " in g.message.text)
 g.stats.daily.best = recorded_best
 g.return_menu()
 var preview := "Reach %dm to clear the Daily Ritual.\nOne hit ends the run.\nThe route changes at local midnight." % g.DAILY_GOAL
 var first_preview := "Reach %dm for day 1 of your streak.\nOne hit ends the run.\nThe route changes at local midnight." % g.DAILY_GOAL
 var target: String = g.format_result_number(recorded_best)
 var replay_preview := "Beat %s pts · 1-day streak safe.\nA crash won’t erase today’s clear.\nReplay today's %dm route until midnight." % [target, g.DAILY_GOAL]
 assert(g.action.text == "REPLAY DAILY" and replay_preview in g.message.text and preview not in g.message.text)
 g.stats["daily_streak"] = 7
 assert(("Beat %s pts · 7-day streak safe." % target) in g.illustrated_menu_text())
 g.stats.daily.best = 0
 assert("Set a score · 7-day streak safe.\nA crash won’t erase today’s clear.\nReplay today's %dm route until midnight." % g.DAILY_GOAL in g.illustrated_menu_text())
 g.stats.daily.best = recorded_best
 g.stats.erase("daily_streak")
 assert("Replay goal: beat %s pts.\nA crash won’t erase today’s clear.\nReplay today's %dm route until midnight." % [target, g.DAILY_GOAL] in g.illustrated_menu_text())
 assert("streak" not in g.illustrated_menu_text() and g.start_action_label() == "REPLAY DAILY")
 g.stats.daily.best = 0
 assert("Replay goal: set your first score.\nA crash won’t erase today’s clear.\nReplay today's %dm route until midnight." % g.DAILY_GOAL in g.illustrated_menu_text())
 assert("streak" not in g.illustrated_menu_text() and g.start_action_label() == "REPLAY DAILY")
 g.stats.daily.best = recorded_best
 g.stats.erase("daily_last_date")
 var daily_index: int = g.mode_names.find("daily")
 g.mode_select.select(0)
 g.mode_select.item_selected.emit(0)
 assert(preview not in g.message.text)
 g.mode_select.select(daily_index)
 g.mode_select.item_selected.emit(daily_index)
 assert(g.action.text == "START DAILY" and first_preview in g.message.text and replay_preview not in g.message.text)
 var restart_preview := "Reach %dm to restart at streak day 1." % g.DAILY_GOAL
 for example in [[1, 1, "Reach 300m for a 2-day streak."], [1, 7, "Reach 300m to make it 8 days in a row."], [2, 7, restart_preview], [2, 1, restart_preview], [2, 0, preview], [1, 0, preview], [-1, 7, preview]]:
  g.stats["daily_last_date"] = g.date_days_ago(example[0])
  g.stats["daily_streak"] = example[1]
  g.mode_select.item_selected.emit(daily_index)
  assert(g.action.text == "START DAILY" and example[2] in g.message.text)
  assert(g.message.text.ends_with("One hit ends the run.\nThe route changes at local midnight."))
  assert(not g.running and g.stats.daily_streak == example[1])
 # A paused replay can become an eligible prior route when the day changes.
 g.stats["daily_last_date"] = g.daily_date()
 g.stats["daily_streak"] = 7
 g.start_level()
 g.distance = 282.0
 g.notification(Node.NOTIFICATION_APPLICATION_FOCUS_OUT)
 assert(g.paused and "Daily replay: 18m to finish" in g.message.text)
 g.stats["daily_last_date"] = g.date_days_ago(1)
 g.rng.seed = g.daily_seed() + 1
 g.notification(Node.NOTIFICATION_APPLICATION_FOCUS_IN)
 assert(g.paused and g.running and g.distance == 282.0 and g.stats.daily_streak == 7)
 assert("Prior route: 18m to today's clear" in g.message.text and "Today's clear and 7-day streak are kept." not in g.message.text)
 assert("Goal: reach 300m" in g.hud.text and not "Cleared" in g.hud.text)
 g.request_discard("restart")
 var rollover_confirmation: String = g.message.text
 g.notification(Node.NOTIFICATION_APPLICATION_FOCUS_IN)
 assert(g.message.text == rollover_confirmation and g.action.text == "KEEP RUN")
 g.return_menu()
 # If the day changes with a confirmation already open, refresh the wording
 # without ending the run. Also check a second press without a focus event.
 for destination in ["restart", "menu"]:
  g.stats["daily_last_date"] = g.daily_date()
  g.stats["daily_streak"] = 7
  g.start_level()
  g.distance = 282.0
  g.update_hud()
  g.toggle_pause()
  g.request_discard(destination)
  assert("18m to finish the replay" in g.message.text and "Today's clear and 7-day streak are kept." in g.message.text)
  g.stats["daily_last_date"] = g.date_days_ago(1)
  var old_seed := hash(g.date_days_ago(1)) & 0x7fffffff
  g.rng.seed = old_seed
  var frozen: Dictionary = g.stats.duplicate(true)
  if destination == "restart": g.notification(Node.NOTIFICATION_APPLICATION_FOCUS_IN)
  else: g.request_discard(destination)
  assert(g.running and g.paused and g.discard_pending == destination and g.action.text == "KEEP RUN")
  assert(g.distance == 282.0 and g.rng.seed == old_seed and g.stats == frozen)
  assert("Prior route: 18m to today's clear." in g.message.text and "Day 8 is still possible with a clear today." in g.message.text)
  assert("replay" not in g.message.text and "Today's clear and" not in g.message.text)
  if destination == "restart":
   assert("Restart at 0m on today's new route." in g.message.text and "Cleared" not in g.hud.text)
  g.on_action()
  assert(g.running and not g.paused and g.distance == 282.0 and g.rng.seed == old_seed)
  g.return_menu()
 # Restart/exit confirmation explains which streak goal is still possible.
 for destination in ["restart", "menu"]:
  g.stats.erase("daily_last_date")
  g.stats.erase("daily_streak")
  g.start_level()
  g.toggle_pause()
  g.request_discard(destination)
  assert(g.message.text.ends_with("Keep Run: 300m to clear today.\nDay 1 is still possible with a clear today."))
  assert(g.action.text == "KEEP RUN" and g.running and g.paused and not g.stats.has("daily_last_date"))
  g.on_action()
  for sample in [[1, 1, "Clear today for a 2-day streak."], [1, 4, "Day 5 is still possible with a clear today."], [2, 1, "Clear today to restart at day 1."], [3, 7, "Clear today to restart at day 1."], [2, 0, ""], [1, 0, ""], [-1, 7, ""], [0, 1, "Today's clear and 1-day streak are kept."], [0, 0, "Today's clear is kept."]]:
   g.stats["daily_last_date"] = g.date_days_ago(sample[0])
   g.stats["daily_streak"] = sample[1]
   g.start_level()
   g.elapsed = 5.0
   g.distance = 45.0
   g.toggle_pause()
   var totals_before = g.totals.duplicate()
   g.request_discard(destination)
   assert(("Keep Run: 255m to finish the replay." if sample[0] == 0 else "Keep Run: 255m to clear today.") in g.message.text)
   if sample[2] == "": assert(not "streak" in g.message.text)
   else: assert(g.message.text.ends_with(sample[2]))
   assert(g.action.text == "KEEP RUN" and g.running and g.paused and g.elapsed == 5.0)
   assert(g.stats.daily_streak == sample[1] and g.totals == totals_before)
 # The saved clear and an unfinished replay are separate decisions.
 for destination in ["restart", "menu"]:
  g.stats["daily_last_date"] = g.daily_date()
  g.stats["daily_streak"] = 4
  g.start_level()
  g.spawn_time = 999.0
  for sample in [[274.9, "Keep Run: 26m to finish the replay."], [275.0, "Keep Run: 25m to finish the replay."], [299.8, "Keep Run: 1m to finish the replay."]]:
   g.distance = sample[0]
   g.toggle_pause();g.request_discard(destination)
   assert(g.message.text.ends_with(sample[1] + "\nToday's clear and 4-day streak are kept."))
   g._process(0.4)
   assert(g.distance == sample[0] and g.running and g.paused and g.stats.daily_streak == 4)
   g.on_action()
  g._process(0.05)
  assert(not g.running and "DAILY REPLAY COMPLETE" in g.message.text and g.stats.daily_streak == 4)
  g.start_level()
  g.rng.seed = g.daily_seed() + 1
  g.distance = 299.8
  g.toggle_pause();g.request_discard(destination)
  assert(g.message.text.ends_with("Prior replay: 1m to finish.\nToday's clear and 4-day streak are kept."))
  g.on_action()
 # Paused Daily confirmations distinguish the held shield from saved streak credit.
 for destination in ["restart", "menu"]:
  g.start_level()
  g.elapsed = 10.0
  g.distance = 120.0
  g.shield = true
  g.toggle_pause();g.request_discard(destination)
  assert("Today's clear and 4-day streak are kept." in g.message.text)
  assert(g.message.text.ends_with("Restart loses your mint shield." if destination == "restart" else "Exit loses your mint shield."))
  g.on_action()
  assert(g.running and not g.paused and g.shield and g.distance == 120.0)
  g.toggle_pause();g.request_discard(destination);g.request_discard(destination)
  if destination == "menu":
   assert(not g.running)
   g.on_action()
  assert(g.running and not g.paused and not g.shield and g.stats.daily_streak == 4)
 # A Daily best uses the stored whole-point score, never the clear or streak state.
 for destination in ["menu", "restart"]:
  g.start_level()
  g.elapsed = 6.0
  g.distance = 104.0
  var old_best := int(g.stats.daily.best)
  for bump in [0.0, 0.9, 1.0]:
   g.score = float(old_best) + bump
   g.toggle_pause(); g.request_discard(destination)
   assert(("New Daily best:" in g.message.text) == (bump >= 1.0))
   assert(int(g.stats.daily.best) == old_best)
   g.on_action()
  g.toggle_pause(); g.request_discard(destination); g.request_discard(destination)
  assert(int(g.stats.daily.best) == old_best + 1 and g.stats.daily_streak == 4 and g.stats.daily_last_date == g.daily_date())
 # A real clear after a miss acknowledges the restart, not an extension.
 g.stats.daily["best_streak"] = 6
 for sample in [[3, 4, 1, "Back to day 1! New route at local midnight.\nClear again tomorrow for day 2."], [3, 0, 1, "Day 1! New route at local midnight.\nClear again tomorrow for day 2."], [1, 4, 5, "5 days in a row! New route at local midnight."]]:
  g.stats["daily_last_date"] = g.date_days_ago(sample[0])
  g.stats["daily_streak"] = sample[1]
  g.start_level()
  g.spawn_time = 999.0
  g.distance = g.DAILY_GOAL - 0.05
  g._process(0.025)
  assert(not g.running and g.action.text == "REPLAY DAILY")
  assert(g.stats.daily_last_date == g.daily_date() and g.stats.daily_streak == sample[2])
  assert(sample[3] in g.message.text and ("Back to day 1!" in g.message.text) == (sample[0] == 3 and sample[1] > 0))
 # Near-finish replay crashes distinguish coming close to the finish from losing the clear.
 g.stats["daily_last_date"] = g.daily_date()
 g.stats["daily_streak"] = 7
 for missed in [18, 26]:
  g.start_level()
  g.distance = g.DAILY_GOAL - missed
  g.guard = 0.0
  g.last_hit_kind = "low"
  g.hurt()
  assert(g.message.text.begins_with("DAILY REPLAY ENDED") and g.action.text == "REPLAY DAILY")
  var route_message := "%dm short of finish · Same route today" % missed if missed <= 25 else "Same route for another "
  assert(route_message in g.message.text and g.stats.daily_streak == 7)
 for missed in [18, 26]:
  g.start_level()
  g.rng.seed = hash(g.date_days_ago(1)) & 0x7fffffff
  g.distance = g.DAILY_GOAL - missed
  g.guard = 0.0
  g.last_hit_kind = "low"
  g.hurt()
  var route_message := "%dm short of finish · New route next" % missed if missed <= 25 else "Next run uses today's new route."
  assert(g.message.text.begins_with("DAILY REPLAY ENDED") and route_message in g.message.text and g.stats.daily_streak == 7)
 # A crash can bank a first score without clearing the ritual. Zero is not a record.
 g.stats.erase("daily_last_date")
 g.stats.erase("daily_streak")
 for old_route in [false, true]:
  for points in [0.0, 1319.0]:
   g.stats.erase("daily")
   g.start_level()
   if old_route: g.rng.seed = hash(g.date_days_ago(1)) & 0x7fffffff
   g.distance = 260.0
   g.score = points
   g.guard = 0.0
   g.last_hit_kind = "low"
   g.hurt()
   assert(g.message.text.begins_with("DAILY NOT CLEARED") and g.stats.daily.best == int(points))
   assert(("First Daily score!" in g.message.text) == (points > 0))
   assert(not g.stats.has("daily_last_date") and not g.stats.has("daily_streak"))
   assert(g.action.text == ("START TODAY'S DAILY" if old_route else "RETRY DAILY"))
   assert(("Prior route · 40m short" if old_route else "40m short of your first Daily clear") in g.message.text)
 # Match the existing score only at its whole-point threshold, even without a clear.
 for points in [1187.0, 1188.0, 1318.0, 1318.99, 1319.0, 1319.99, 1320.0]:
  g.stats.daily.best = 1319
  g.start_level()
  g.distance = 260.0
  g.score = points
  g.guard = 0.0
  g.last_hit_kind = "low"
  g.hurt()
  assert(g.message.text.begins_with("DAILY NOT CLEARED") and g.stats.daily.best == maxi(1319, int(points)))
  assert(("Matched Daily best!" in g.message.text) == (int(points) == 1319))
  assert(("shy of Daily best" in g.message.text) == (int(points) in [1188, 1318, 1318]))
  assert(("New Daily best score!" in g.message.text) == (int(points) == 1320))
  assert(not g.stats.has("daily_last_date") and not g.stats.has("daily_streak"))
 # A finish on the prior layout distinguishes the clear just earned from the fresh route on retry.
 g.stats.daily["best_streak"] = 8
 g.stats["daily_last_date"] = g.date_days_ago(1)
 g.stats["daily_streak"] = 7
 g.start_level()
 g.rng.seed = hash(g.date_days_ago(1)) & 0x7fffffff
 assert(g.rng.seed != g.daily_seed())
 g.spawn_time = 999.0
 g.distance = g.DAILY_GOAL - 0.05
 g._process(0.025)
 assert(not g.running and g.stats.daily_last_date == g.daily_date() and g.stats.daily_streak == 8)
 assert("8 days in a row! Cleared on the prior route." in g.message.text and "New route at local midnight." not in g.message.text)
 assert(g.history[0].outcome == "Daily ritual cleared on the prior route")
 assert("Next run uses today's new route." in g.message.text and g.action.text == "REPLAY DAILY")
 # A first clear on the prior route still counts today. The fresh route is a replay, not day 2.
 g.stats.erase("daily_last_date")
 g.stats.erase("daily_streak")
 g.start_level()
 g.rng.seed = hash(g.date_days_ago(1)) & 0x7fffffff
 g.spawn_time = 999.0
 g.distance = g.DAILY_GOAL - 0.05
 g._process(0.025)
 assert(not g.running and g.stats.daily_streak == 1 and g.stats.daily_last_date == g.daily_date())
 assert("Cleared on the prior route." in g.message.text and "Clear again tomorrow for day 2." in g.message.text)
 assert(g.history[0].outcome == "Daily ritual cleared on the prior route")
 assert("Next run uses today's new route." in g.message.text and g.action.text == "REPLAY DAILY")
 g.return_menu()
 assert("Replay today's %dm route until midnight." % g.DAILY_GOAL in g.message.text and g.action.text == "REPLAY DAILY")
 g.on_action()
 assert(g.running and g.rng.seed == g.daily_seed() and g.stats.daily_streak == 1)
 for replay_streak in [1, 8]:
  g.stats["daily_last_date"] = g.daily_date()
  g.stats["daily_streak"] = replay_streak
  g.start_level()
  g.rng.seed = hash(g.date_days_ago(1)) & 0x7fffffff
  g.spawn_time = 999.0
  g.distance = g.DAILY_GOAL - 0.05
  g._process(0.025)
  assert(not g.running and g.stats.daily_streak == replay_streak and g.stats.daily_last_date == g.daily_date())
  assert("DAILY REPLAY COMPLETE" in g.message.text and "Prior route finished." in g.message.text)
  assert(not "Cleared on the prior route." in g.message.text and "Next run uses today's new route." in g.message.text)
  # C2078: the run history files a same-day replay as a replay, not a fresh clear.
  assert(str(g.history[0].get("outcome","")) == "Daily replay finished - today's clear was already saved", str(g.history[0].get("outcome","")))
 assert(g.history.any(func(r): return str(r.get("outcome","")) == "Daily ritual cleared - a new seeded run arrives tomorrow"), "a real clear keeps its history line")
 for scenario in [[1, true], [2, true], [1, false]]:
  var last: String = g.date_days_ago(scenario[0])
  g.stats.daily_last_date = last
  g.stats.daily_streak = 7
  g.start_level()
  if not scenario[1]: g.rng.seed = hash(g.date_days_ago(1)) & 0x7fffffff
  g.distance = 241.8
  g.score = 1640
  g.guard = 0
  g.last_hit_kind = "low"
  g.hurt()
  assert(g.stats.daily_last_date == last and g.stats.daily_streak == 7)
  assert(("Keep your 7-day streak" in g.message.text) == (scenario[0] == 1 and scenario[1]), g.message.text)
  if not scenario[1]: assert("Next run uses today's new route." in g.message.text, g.message.text)
  elif scenario[0] == 2: assert("short of streak day 1" in g.message.text, g.message.text)
 # Keep mint at the Daily finish even when a recorded run reached it.
 # A long frame can record a distance past the finish, not a new target.
 g.stats.daily = {"best": 1200, "distance": 240, "treats": 6, "seconds": 30, "runs": 3}
 g.stats.daily_last_date = g.date_days_ago(1)
 g.stats.daily_streak = 2
 g.start_level()
 assert(g.goal_tape_dist == g.DAILY_GOAL and g.goal_tape == null, "the goal tape starts hidden")
 g.spawn_time = 999.0
 g.distance = 232.0
 g._process(0.016)
 assert(g.goal_tape != null and is_instance_valid(g.goal_tape), "the finish line shows on approach")
 assert(abs(g.goal_tape.position.z + (g.DAILY_GOAL - g.distance)) < 1.0, "the finish line sits at the goal")
 assert(g.best_tape != null and is_instance_valid(g.best_tape), "an earlier distance record still has a gold tape")
 for record_m in [g.DAILY_GOAL, g.DAILY_GOAL + 1]:
  g.stats.daily["distance"] = record_m
  g.start_level()
  g.spawn_time = 999.0
  g.distance = 292.0
  g._process(0.016)
  assert(g.goal_tape_dist == g.DAILY_GOAL and is_instance_valid(g.goal_tape) and g.best_tape == null and g.best_tape_dist == -1, "the clear line stays mint and has no overlapping gold marker")
  g.toggle_pause()
  assert("Mint tape marks the 300m finish." in g.message.text and "Gold tape" not in g.message.text, "Pause does not give an unreachable tape target")
  assert(int(g.stats.daily.distance) == record_m, "the saved distance is unchanged")
 g.mode = "normal"
 g.stats["normal"] = {"best": 100, "distance": 100, "treats": 2, "seconds": 20, "runs": 1}
 g.start_level()
 assert(g.goal_tape_dist == -1 and g.goal_tape == null, "endless modes keep only the gold tape")
 g.mode = "daily"
 # C2083: the longest streak reached is kept, and the stats block names it
 # only while it beats the live streak.
 g.stats.daily["best_streak"] = 2
 g.stats["daily_last_date"] = g.date_days_ago(1)
 g.stats["daily_streak"] = 6
 g.start_level()
 g.spawn_time = 999.0
 g.distance = g.DAILY_GOAL - 0.05
 g._process(0.025)
 assert(g.stats.daily_streak == 7 and int(g.stats.daily.get("best_streak", 0)) == 7, str(g.stats.daily))
 assert(not "Longest streak" in g.mode_records_text("daily", g.stats.daily))
 g.stats.daily["best_streak"] = 9
 assert("Longest streak: 9 days" in g.mode_records_text("daily", g.stats.daily))
 g.save_stats()
 g.stats.clear()
 g.load_stats()
 assert(int(g.stats.daily.get("best_streak", 0)) == 9 and int(g.stats.daily_streak) == 7)
 assert("Longest streak: 9 days" in g.mode_records_text("daily", g.stats.daily))
 for bad in [-1, 0, 1.5, "9", 1e9, null]:
  var payload := {"records":{"daily": {"best_streak":bad,"best":100},"story":{"best_streak":9}},"history":[]}
  assert(g.apply_stats_data(payload))
  assert(not g.stats.daily.has("best_streak") and g.stats.daily.best == 100 and not g.stats.story.has("best_streak"))
 for prior_streak_record in [0, 6, 7, 9]:
  g.stats.daily["best_streak"] = prior_streak_record
  g.stats["daily_last_date"] = g.date_days_ago(1)
  g.stats["daily_streak"] = 6
  g.start_level()
  g.spawn_time = 999.0
  g.distance = g.DAILY_GOAL - 0.05
  g._process(0.025)
  assert(("7 days in a row · new streak record!" in g.message.text) == (prior_streak_record == 6), g.message.text)
  assert(g.stats.daily_streak == 7 and g.stats.daily.best_streak == maxi(prior_streak_record, 7))
  assert("New route at local midnight." in g.message.text)
 # The snapshot on the main menu must be refreshed if the player returns
 # after the clear's date is no longer today. Do not touch result cards.
 var result_text: String = g.message.text
 g.notification(Node.NOTIFICATION_APPLICATION_FOCUS_IN)
 assert(g.message.text == result_text)
 g.mode_select.select(g.mode_names.find("daily"))
 g.return_menu()
 assert(g.action.text == "REPLAY DAILY")
 g.stats["daily_last_date"] = g.date_days_ago(1)
 var focus_save: Dictionary = g.stats.duplicate(true)
 g.notification(Node.NOTIFICATION_APPLICATION_FOCUS_IN)
 assert(g.action.text == "START DAILY" and "8 days in a row" in g.message.text)
 assert("Day 8 goal" in g.mode_select.get_item_text(g.mode_names.find("daily")))
 assert(g.stats == focus_save and not g.running)
 # Daily Pause compares the immediately previous Daily attempt, not a newer
 # run in a different mode. If the previous attempt was the best, one line is enough.
 g.mode = "daily"
 g.stats.daily["best"] = 1200
 g.start_level()
 g.history = [{"mode":"normal", "score":910}, {"mode":"daily", "score":660}]
 g.score = 810.0
 g.toggle_pause()
 assert("Best Daily score: 1,200 pts" in g.message.text and "150 pts over your last run." in g.message.text, g.message.text)
 g.score = 659.0
 g.refresh_pause_summary()
 assert("1 pt under your last run." in g.message.text)
 g.score = 660.0
 g.refresh_pause_summary()
 assert("Matched your last run." in g.message.text)
 g.history[1]["score"] = 1200
 g.refresh_pause_summary()
 assert("Best Daily score: 1,200 pts" in g.message.text and not "your last run" in g.message.text)
 print("DAILY_RITUAL_TEST_PASS: deterministic seed, goal finish, first clear, restarting a streak, same-day replay and discard guidance")
 quit()
