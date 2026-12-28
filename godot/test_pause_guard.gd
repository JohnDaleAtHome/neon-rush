extends SceneTree
func _init(): call_deferred("run")
func assert_pause_back(g):
 var text_size: int = g.message.get_theme_font_size("font_size")
 var line_count: int = g.message.get_line_count()
 var text_height: float = g.message.get_theme_default_font().get_height(text_size) * line_count + g.message.get_theme_constant("line_spacing") * maxi(0, line_count - 1)
 assert(g.story_back.visible)
 assert(g.story_back.position.y <= g.message.position.y and g.story_back.get_rect().end.y >= g.message.position.y + text_height + 3.0)
 assert(g.story_back.get_rect().end.y <= g.panel.position.y - 8.0)

func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "story"
 g.level = 2
 g.pieces = g.PIECES.slice(0,2)
 g.start_level()
 g._process(1)
 var before = g.stats.get("story",{}).get("runs",0)
 # C2015: a pickup spark in flight must not freeze over the pause card.
 g.spawn_collect_spark(g.player.position)
 assert(g.collect_sparks.size() == 1)
 var live_spark: ColorRect = g.collect_sparks[0].node
 # C2017: a live score or dew pulse must not stay frozen on the paused readouts.
 g.hud_pulse = 0.3
 g.hud.scale = Vector2.ONE * 1.1
 g.hud.self_modulate = Color(1.0, 0.9, 0.6)
 g.progress_pulse = 0.3
 g.progress_label.scale = Vector2.ONE * 1.1
 g.progress_label.self_modulate = Color(0.7, 1.0, 0.87)
 g.toggle_pause()
 assert(g.collect_sparks.is_empty() and not live_spark.visible, "pause clears an in-flight pickup spark")
 assert(g.hud_pulse == 0.0 and g.hud.scale == Vector2.ONE and g.hud.self_modulate == Color.WHITE, "pause rests the score chip pulse")
 assert(g.progress_pulse == 0.0 and g.progress_label.scale == Vector2.ONE and g.progress_label.self_modulate == Color.WHITE, "pause rests the dew line pulse")
 assert(g.message.text.split("\n")[2] == "25s to help the firefly · Time 1s", g.message.text)
 g._process(2)
 assert(g.elapsed == 1)
 assert(not g.progress_label.visible and not g.status_label.visible)
 assert(not g.chain_bar.visible and not g.status_back.visible, "live meters and strip backing hide during pause")
 assert_pause_back(g)
 g.score = 1650.0
 g.request_discard("menu")
 assert_pause_back(g)
 assert(not g.stats.has("story") or int(g.stats.story.best) < 1650)
 assert(g.running and g.paused and g.elapsed == 1 and g.action.text == "KEEP RUN")
 assert(g.pause_button.text == "KEEP RUN")
 assert(is_equal_approx(g.pause_button.get_rect().end.x, g.get_viewport().get_visible_rect().size.x - 12.0))
 assert(g.message.text == "Exit Story Level 3 to the main menu?\nKeep Run: 25s to help the firefly.\n1,650 pts will set your first record.\nCheckpoint kept: Cinnamon Grove.\n2 of 5 bridge pieces kept.")
 # P toggles the plain Pause card but does not skip either confirmation.
 var pause_key := InputEventKey.new()
 pause_key.keycode = KEY_P
 for choice in ["restart", "menu"]:
  g.request_discard(choice)
  var kept_text: String = g.message.text
  for pressed in [true, false]:
   pause_key.pressed = pressed
   root.push_input(pause_key)
  assert(g.paused and g.discard_pending == choice and g.message.text == kept_text and g.elapsed == 1)
 g.cancel_pause_discard()
 for expected_pause in [false, true]:
  for pressed in [true, false]:
   pause_key.pressed = pressed
   root.push_input(pause_key)
  assert(g.paused == expected_pause and g.elapsed == 1)
 # Back disarms the confirmation and returns focus to the safe Pause action.
 for use_pad in [false, true]:
  var destination: String = "restart" if use_pad else "menu"
  if g.discard_pending != destination: g.request_discard(destination)
  var back: InputEvent
  if use_pad:
   back = InputEventJoypadButton.new()
   back.button_index = JOY_BUTTON_B
  else:
   back = InputEventKey.new()
   back.keycode = KEY_ESCAPE
  back.pressed = true
  root.push_input(back)
  back.pressed = false
  root.push_input(back)
  assert(g.running and g.paused and g.elapsed == 1 and g.discard_pending == "")
  assert(g.action.has_focus() and g.action.text == "RESUME RUN" and g.pause_button.text == "RESUME")
  assert("25s to help the firefly" in g.message.text and "Exit" not in g.message.text)
  assert(g.fresh_button.text == "RESTART RUN" and g.menu_button.text == "DISCARD RUN & GO TO MENU")
  assert(not g.stats.has("story") or int(g.stats.story.best) < 1650)
 g.request_discard("menu")
 g.pause_button.pressed.emit()
 assert(g.running and not g.paused and g.discard_pending == "" and g.elapsed == 1)
 assert(g.pause_button.text == "PAUSE" and g.pause_button.size.x == 92.0)
 assert(g.story_back.visible and g.story_back.position.y == g.message.position.y - 4.0, "Resume replaces the pause backing with the live banner backing")
 assert(g.story_back.get_rect().end.y > g.progress_label.position.y, "the live backing also covers the objective")
 assert(g.status_back.visible and g.status_back.get_rect().end.y < g.message.position.y, "the restored status strip stays above the banner")
 # C2019: resuming restores the opening banner, so the objective line must
 # sit under it rather than through its last hint line.
 assert(g.progress_label.position.y >= g.message.position.y + g.banner_text_height() + 9.0, "objective line clears the resumed banner")
 assert(g.progress_label.visible and g.status_label.visible)
 g.toggle_pause()
 assert(g.pause_button.text == "RESUME")
 g.on_fresh_pressed()
 assert(g.running and g.paused and g.fresh_button.text == "DISCARD & RESTART?")
 assert(g.pause_button.text == "KEEP RUN")
 assert(g.message.text == "Restart Level 3: Cinnamon Grove?\nKeep Run: 25s to help the firefly.\n1,650 pts will set your first record.\n2 of 5 bridge pieces kept.")
 assert_pause_back(g)
 g.on_fresh_pressed()
 assert(g.running and not g.paused and g.elapsed == 0 and g.level == 2 and g.pieces.size() == 2)
 assert(g.pause_button.text == "PAUSE")
 assert(g.stats.story.runs == before+1 and int(g.stats.story.best) == 1650)
 g._process(1)
 assert(g.chain_bar.visible, "progress meter returns when play resumes")
 g.toggle_pause()
 g.request_discard("menu")
 g.request_discard("menu")
 assert(not g.running and not g.paused and g.fresh_button.text == "NEW STORY JOURNEY")
 assert(g.stats.story.runs == before+2)
 assert(g.level == 2 and g.pieces == g.PIECES.slice(0,2))
 for early in [[1, 19.0, "Keep Run: 6s to lift the lantern."], [3, 22.1, "Keep Run: 5s to meet the turtle."]]:
  g.level = early[0]
  g.pieces = g.PIECES.slice(0, g.level)
  g.start_level()
  g.elapsed = early[1]
  g.toggle_pause()
  for destination in ["menu", "restart"]:
   g.request_discard(destination)
   assert(g.message.text.split("\n")[1] == early[2], g.message.text)
   assert(g.message.text.ends_with("%d of 5 bridge pieces kept." % g.level))
   assert_pause_back(g)
   g._process(0.2)
   assert(g.paused and g.elapsed == early[1] and not g.unlock)
  g.on_action()
  assert(not g.paused and g.elapsed == early[1])
 g.level = 0
 g.pieces = []
 g.start_level()
 g.elapsed = 8.0
 g.toggle_pause()
 g.request_discard("menu")
 assert(g.message.text == "Exit Story Level 1 to the main menu?\nKeep Run: 6 dew drops, then take the vial.\nNo Story checkpoint yet.")
 assert_pause_back(g)
 g.on_action()
 assert(g.running and not g.paused and g.elapsed == 8.0)
 g.toggle_pause()
 g.request_discard("menu")
 g.request_discard("menu")
 assert(not g.running and g.level == 0 and g.pieces.is_empty() and g.action.text == "BEGIN JOURNEY")
 g.on_action()
 assert(g.running and g.level == 0 and g.elapsed == 0)
 g.begin_unlock()
 g.toggle_pause()
 g.request_discard("menu")
 assert(g.message.text.ends_with("You lose the unsaved Moon Dew Vial.\nFinish the crossing to save it."))
 g.request_discard("restart")
 assert(g.message.text.ends_with("You lose the unsaved Moon Dew Vial.\nFinish the crossing to save it."))
 g.on_action()
 assert(g.running and not g.paused and g.unlock and g.pieces.is_empty())
 g.start_level()
 for dew_case in [[0, "Launch pad: 0 / 6 dew"], [1, "Launch pad: 1 / 6 dew"], [2, "Launch pad: 2 / 6 dew"], [3, "Launch pad: 3 / 6 dew"], [4, "Launch pad: 2 dew drops left"], [5, "1 dew drop left, then take the vial"]]:
  g.dew = dew_case[0]
  g.toggle_pause()
  assert((dew_case[1] + " · Time 0s") in g.message.text)
  # C2242: the Meadow pause card names the run points instead of a bridge
  # cell that cannot move in that level.
  # C2399ay: the card now separates its last row with the middle dot the row
  # above it and the mission pause card already use, instead of " / " padded
  # with double spaces.
  assert("Hearts %d · " % g.hearts in g.message.text and "Bridge" not in g.message.text)
  assert_pause_back(g)
  var drops: int = 6 - dew_case[0]
  var expected := "Keep Run: %d dew %s, then take the vial." % [drops, "drop" if drops == 1 else "drops"]
  for destination in ["menu", "restart"]:
   g.request_discard(destination)
   assert(g.message.text.split("\n")[1] == expected)
   assert(g.message.text.ends_with("No Story checkpoint yet.") == (destination == "menu"))
   assert_pause_back(g)
   g._process(0.2)
   assert(g.paused and g.dew == dew_case[0] and g.pieces.is_empty())
  g.on_action()
  assert(not g.paused and g.dew == dew_case[0])
 g.toggle_pause()
 g._process(0.2)
 assert(g.paused and g.elapsed == 0.0 and g.dew == 5 and g.pieces.is_empty())
 g.on_action()
 g.spawn_time = 999.0
 var sixth_dew = g.box(Vector3.ONE, Vector3(0, 1, 0), Color.WHITE)
 sixth_dew.set_meta("kind", "orb")
 g.entities.append(sixth_dew)
 g._process(1.0 / 60.0)
 assert(g.dew == 6 and not g.pending_advance)
 g.toggle_pause()
 assert("Moon Dew Vial ready on resume · Time 0s" in g.message.text)
 assert_pause_back(g)
 g.request_discard("restart")
 assert(g.message.text.split("\n")[1] == "Keep Run: Moon Dew Vial ready.")
 assert_pause_back(g)
 g._process(0.2)
 assert(g.dew == 6 and not g.pending_advance and g.pieces.is_empty())
 g.on_action()
 g._process(1.0 / 60.0)
 assert(g.pending_advance and g.action.text == "TAKE MOON DEW VIAL" and g.pieces.is_empty())
 g.level = 4
 g.pieces = g.PIECES.slice(0, 4)
 g.stats["story"] = {"best": 0, "distance": 0, "treats": 0, "seconds": 0, "runs": 0}
 g.start_level()
 g.elapsed = 14.0
 g.shadow_gap = 4.2
 g.hearts = 2
 g.update_hud()
 assert("Hearts 2   " in g.hud.text and "s left" in g.hud.text and not "Last heart" in g.hud.text, "C2239: the timed chapter counts seconds left in the cell that used to repeat the piece tally")
 g.hearts = 1
 g.update_hud()
 # C2192: inside the band the danger row leads with the cue, gap trailing.
 assert("Last heart   " in g.hud.text and "s left" in g.hud.text and "TOO CLOSE!" in g.hud.text and "· 4.2m" in g.hud.text)
 g.toggle_pause()
 # C1851: Shadow Comet names the treats that clear the TOO CLOSE band too.
 assert("14s to offer a mochi · 0 pts · Time 14s\nShadow 4.2m (too close!)  /  Hearts 1\n2 more treats to clear TOO CLOSE.\nGrab treats to push Shadow back." in g.message.text, g.message.text)
 assert_pause_back(g)
 g._process(2)
 assert(g.elapsed == 14.0 and is_equal_approx(g.shadow_gap, 4.2))
 g.on_action()
 assert(not g.paused and g.elapsed == 14.0 and is_equal_approx(g.shadow_gap, 4.2) and g.hearts == 1)
 g.shield = true
 g.toggle_pause()
 assert(g.message.text.ends_with("Grab treats. Shield won't stop Shadow."))
 assert_pause_back(g)
 g.on_action()
 assert(not g.paused and g.shield)
 g.shield = false
 for edge in [[14.0, 6.0, "Keep Run: 14s to offer a mochi."], [24.9, 6.0, "Keep Run: 4s to offer a mochi."], [24.9, 5.99, "Keep Run: Shadow close. Grab treats."], [25.0, 4.2, "Keep Run: 3s to offer a mochi."]]:
  g.elapsed = edge[0];g.shadow_gap = edge[1]
  for destination in ["menu", "restart"]:
   g.toggle_pause()
   g.request_discard(destination)
   assert(g.message.text.split("\n")[1] == edge[2])
   assert(g.message.text.ends_with("4 of 5 bridge pieces kept."))
   assert_pause_back(g)
   g._process(0.3)
   assert(g.elapsed == edge[0] and g.shadow_gap == edge[1] and g.pieces.size() == 4)
   g.on_action()
   assert(not g.paused and g.elapsed == edge[0] and not g.pending_advance)
 g.spawn_time = 999.0
 g.shadow_gap = 5.7
 var comet_rescue = g.box(Vector3.ONE, Vector3(g.LANES[g.lane],1.0,0.65), Color.WHITE)
 comet_rescue.set_meta("kind", "orb")
 g.entities.append(comet_rescue);g._process(0.016)
 assert(g.shadow_gap >= 6.0 and g.running and g.pieces.size() == 4)
 g.elapsed = 27.9
 g.toggle_pause()
 assert("1s to offer a mochi" in g.message.text and "· Time 27s" in g.message.text, g.message.text)
 g._process(1.0)
 assert(g.elapsed == 27.9 and g.pieces.size() == 4 and not g.pending_advance)
 g.request_discard("restart")
 assert(g.message.text.split("\n")[1] == "Keep Run: 1s to offer a mochi.")
 assert(g.message.text.ends_with("4 of 5 bridge pieces kept."))
 assert_pause_back(g)
 g.on_action()
 g.update_hud()
 assert(g.progress_label.text == "SURVIVE 1s · THEN OFFER A MOCHI")
 assert(g.pieces.size() == 4 and not g.pending_advance)
 g.spawn_time = 999.0
 g._process(0.2)
 assert(g.pending_advance and g.action.text == "OFFER A MOCHI" and g.pieces.size() == 4)
 g.mode = "daily"
 g.stats.erase("daily_last_date")
 g.stats.erase("daily_streak")
 g.start_level()
 g._process(1)
 g.distance = 283.1
 g.score = 21.0
 g.toggle_pause()
 assert("17m to start a streak · No shield" in g.message.text, "a first Daily pause shows what the remaining distance earns")
 assert("Time 1s" in g.message.text and not "Best Daily score" in g.message.text)
 assert(not "Today's clear is kept." in g.message.text and not "over Daily best" in g.message.text)
 g.stats["daily"] = {"best": 20, "runs": 1}
 for points in [20.0, 20.99, 21.0]:
  g.toggle_pause()
  g.score = points
  g.toggle_pause()
  assert(("1 pt over Daily best." in g.message.text) == (points == 21.0) and g.stats.daily.best == 20)
  assert(("Daily best matched · 1 pt to beat it" in g.message.text) == (points < 21.0) and not "Best Daily score" in g.message.text)
 g.stats["daily"] = {"best": 100, "runs": 1}
 for points in [89.0, 90.0, 99.0]:
  g.toggle_pause()
  g.score = points
  g.toggle_pause()
  assert(("%d pts to beat Daily best" % (101 - points) in g.message.text) == (points >= 90.0) and not "over Daily best" in g.message.text and g.stats.daily.best == 100)
  assert(("Best Daily score: 100 pts" in g.message.text) == (points < 90.0))
 g.stats["daily"] = {"best": 20, "runs": 1}
 g.toggle_pause()
 g.score = 21.0
 g.toggle_pause()
 g.toggle_pause()
 g.score = 21.0
 g.stats.erase("daily")
 g.toggle_pause()
 assert_pause_back(g)
 g.on_fresh_pressed()
 assert(g.message.text == "Restart the Daily run?\nRestart at 0m on the same route.\nKeep Run: 17m to clear today.\nDay 1 is still possible with a clear today.\nFirst Daily score: 21 pts.")
 assert(g.running and g.paused and g.elapsed == 1)
 g.on_action()
 assert(g.running and not g.paused and g.elapsed == 1 and not g.shield)
 g.stats["daily_streak"] = 1
 for days_ago in [1,2]:
  g.stats["daily_last_date"] = g.date_days_ago(days_ago)
  g.toggle_pause()
  assert(("17m to streak day 2 · No shield" in g.message.text) == (days_ago == 1))
  assert(("17m to streak day 1 · No shield" in g.message.text) == (days_ago == 2))
  assert_pause_back(g)
  g.on_action()
 var current_daily_seed: int = g.rng.seed
 g.rng.seed = current_daily_seed + 1
 g.toggle_pause()
 assert("Prior route: 17m to today's clear · No shield" in g.message.text, "a previous route can still earn a clear for today")
 g.on_action()
 g.stats["daily_last_date"] = g.date_days_ago(1)
 g.stats["daily_streak"] = 7
 g.toggle_pause()
 assert("Prior route: 17m to today's clear · No shield" in g.message.text and not "day 8" in g.message.text)
 assert_pause_back(g)
 g.on_action()
 g.stats["daily_last_date"] = g.daily_date()
 g.toggle_pause()
 assert("Prior replay: 17m to finish · No shield" in g.message.text and "Today's clear and 7-day streak are kept." in g.message.text)
 g.on_action()
 g.stats["daily_last_date"] = g.date_days_ago(1)
 g.rng.seed = current_daily_seed
 g.chain=2;g.chain_time=2.4
 g.toggle_pause()
 assert(g.message.text.ends_with("\n1 treat to magnet (2.4s)"))
 g._process(0.5)
 assert(g.chain==2 and is_equal_approx(g.chain_time,2.4))
 assert("17m to streak day 8 · No shield" in g.message.text)
 assert_pause_back(g)
 g.on_action()
 assert(not g.paused and g.elapsed == 1 and g.stats.daily_streak == 7)
 for edge in [[274.9, "Keep Run: 26m to clear today."], [275.0, "Keep Run: 25m to clear today."], [299.8, "Keep Run: 1m to clear today."]]:
  g.distance = edge[0]
  g.toggle_pause()
  g.request_discard("menu")
  assert(g.message.text.split("\n")[1] == edge[1])
  assert_pause_back(g)
  g.on_action()
  assert(not g.paused and g.distance == edge[0] and g.stats.daily_streak == 7)
 # Simulate pausing a run begun on the previous date, then restarting it.
 var previous_daily_seed := hash(g.date_days_ago(1)) & 0x7fffffff
 assert(previous_daily_seed != g.daily_seed())
 g.rng.seed = previous_daily_seed
 g.toggle_pause()
 g.on_fresh_pressed()
 assert(g.message.text == "Restart the Daily run?\nRestart at 0m on today's new route.\nPrior route: 1m to today's clear.\nDay 8 is still possible with a clear today.\nFirst Daily score: 21 pts.")
 assert(g.rng.seed == previous_daily_seed and g.paused)
 assert_pause_back(g)
 g.on_fresh_pressed()
 assert(g.running and not g.paused and g.rng.seed == g.daily_seed() and g.distance == 0.0)
 assert(g.stats.daily_streak == 7 and g.stats.daily_last_date == g.date_days_ago(1))
 g.toggle_pause()
 g.on_fresh_pressed()
 assert(g.message.text.ends_with("Keep Run: 300m to clear today.\nDay 8 is still possible with a clear today."))
 assert_pause_back(g)
 g.on_fresh_pressed()
 assert(not g.paused and g.elapsed == 0 and g.stats.daily_streak == 7 and g.stats.daily_last_date == g.date_days_ago(1))
 g._process(1)
 g.score = 21.0
 g.toggle_pause()
 g.request_discard("menu")
 assert(g.message.text == "Exit Daily run to menu?\nKeep Run: %dm to clear today.\nDay 8 is still possible with a clear today." % (300 - int(g.distance)))
 assert_pause_back(g)
 g.request_discard("menu")
 assert(not g.running and g.stats.daily_streak == 7 and g.stats.daily_last_date == g.date_days_ago(1))
 g.start_level()
 g.stats["daily_last_date"] = g.daily_date()
 g.stats["daily"] = {"best": 3450, "distance": 300, "treats": 18, "seconds": 48, "runs": 3}
 g.shield = true
 g.distance = 299.8
 g.score = 3450.75
 g.magnet_time=2.4
 g.toggle_pause()
 assert("\nMagnet 2.4s\n" in g.message.text)
 g._process(0.5)
 assert(is_equal_approx(g.magnet_time,2.4))
 assert("Daily replay: 1m to finish · Shield blocks 1 hit" in g.message.text)
 assert("\nToday's clear and 7-day streak are kept.\n" in g.message.text)
 assert(("Daily best matched · 1 pt to beat it" in g.message.text.split("\n")))
 assert_pause_back(g)
 g.on_action()
 g.score = 3432.5
 g.toggle_pause()
 assert(("19 pts to beat Daily best" in g.message.text.split("\n")))
 assert_pause_back(g)
 g.on_action()
 g.score = 3000.0
 for sample in [[274.9, true, "Best Daily score: 3,450 pts"], [275.0, true, "451 pts to beat Daily best"], [299.8, false, "Best Daily score: 3,450 pts"]]:
  g.distance = sample[0]
  g.rng.seed = g.daily_seed() if sample[1] else g.daily_seed() + 1
  g.toggle_pause()
  assert((sample[2] in g.message.text.split("\n")), "pause replay score context at %s: %s" % [sample, g.message.text])
  g.on_action()
 g.rng.seed = g.daily_seed()
 g.stats.daily.best = 0
 for sample in [[0.0, true, "Clear kept · Set your first score."], [1.0, true, "Today's clear and 7-day streak are kept."], [0.0, false, "Today's clear and 7-day streak are kept."]]:
  g.score = sample[0]
  g.rng.seed = g.daily_seed() if sample[1] else g.daily_seed() + 1
  g.toggle_pause()
  assert((sample[2] in g.message.text.split("\n")) and g.stats.daily.best == 0)
  assert_pause_back(g)
  g.on_action()
 g.stats.daily.best = 3450
 g.rng.seed = g.daily_seed()
 g.score = 3451.0
 g.toggle_pause()
 assert(("1 pt over Daily best." in g.message.text.split("\n")) and int(g.stats.daily.best) == 3450)
 assert_pause_back(g)
 g.on_action()
 assert(not g.paused and g.score == 3451.0 and g.distance == 299.8 and g.shield)
 g.score = 4129.0
 g.elapsed = 12.0
 g.toggle_pause()
 assert(("679 pts over Daily best." in g.message.text.split("\n")))
 assert_pause_back(g)
 g.stats["daily_streak"] = 4
 g.on_fresh_pressed()
 assert(g.message.text == "Restart the Daily replay?\nRestart at 0m on the same route.\nKeep Run: 1m to finish the replay.\nToday's clear and 4-day streak are kept.\nNew Daily best: 4,129 pts.\nRestart loses your mint shield.")
 assert_pause_back(g)
 g.on_fresh_pressed()
 assert(not g.paused and g.elapsed == 0 and g.stats.daily_last_date == g.daily_date() and g.stats.daily_streak == 4 and int(g.stats.daily.best) == 4129)
 g._process(1)
 g.toggle_pause()
 g.request_discard("menu")
 assert(g.message.text == "Exit Daily replay to menu?\nKeep Run: %dm to finish the replay.\nToday's clear and 4-day streak are kept." % (300 - int(g.distance)))
 assert_pause_back(g)
 g.request_discard("menu")
 assert(not g.running and g.stats.daily_last_date == g.daily_date() and g.stats.daily_streak == 4)
 g.mode = "mission"
 g.options.buttons = false
 g.start_level()
 g.toggle_pause()
 assert("Mochi 0 / 6 · 6 left to open the crossing." in g.message.text and g.message.text.ends_with("Low blocks: swipe up or Space."), g.message.text)
 g.on_action()
 g.options.buttons = true
 assert(not g.paused and g.mission_cores == 0)
 for mochi in range(6):
  g.mission_cores = mochi
  for destination in ["menu", "restart"]:
   g.toggle_pause()
   g.request_discard(destination)
   var expect_goal := "Keep Run: %d mochi to Frost Crossing." % (6 - mochi)
   var reset_note := "Restart at 0 of 6." if destination == "restart" else "Next Mission starts at 0 of 6."
   var want := "%s\nLose %d mochi. %s" % [expect_goal, mochi, reset_note] if mochi > 0 else expect_goal
   assert(g.message.text.ends_with(want))
   if mochi == 0: assert(not g.message.text.contains("Lose "))
   assert_pause_back(g)
   g._process(1.0)
   assert(g.paused and g.mission_cores == mochi and g.mission_phase == 0)
   g.on_action()
   assert(not g.paused and g.mission_cores == mochi and g.mission_phase == 0)
 g.mission_cores = 5
 g.hearts = 1
 g.update_hud()
 assert("Last heart  Mochi 5 / 6" in g.hud.text)
 g.score = 1284
 g.elapsed = 67.9
 g.toggle_pause()
 g.request_discard("menu")
 assert(g.message.text.ends_with("Keep Run: 1 mochi to Frost Crossing.\n1,284 pts will set your first record.\nLose 5 mochi. Next Mission starts at 0 of 6."))
 assert_pause_back(g)
 g.on_action()
 assert(g.running and not g.paused and g.mission_cores == 5 and g.elapsed == 67.9)
 g.toggle_pause()
 assert(g.message.text.ends_with("Phase 1 / 3: Gather mochi\nMochi 5 / 6 · last one opens Frost Crossing.\nLast heart · 1,284 pts · Time 1m 07s\nLow blocks: JUMP or Space."), g.message.text)
 assert_pause_back(g)
 g._process(2)
 assert(g.elapsed == 67.9)
 g.on_action()
 assert(not g.paused and g.mission_phase == 0 and g.mission_cores == 5 and g.hearts == 1 and g.score == 1284)
 g.toggle_pause()
 g.on_fresh_pressed()
 assert(g.message.text.ends_with("Keep Run: 1 mochi to Frost Crossing.\n1,284 pts will set your first record.\nLose 5 mochi. Restart at 0 of 6."))
 assert_pause_back(g)
 assert(g.mission_cores == 5)
 g.on_action()
 assert(not g.paused and g.mission_cores == 5 and g.hearts == 1)
 g.toggle_pause()
 g.on_fresh_pressed()
 g.on_fresh_pressed()
 assert(g.running and not g.paused and g.mission_cores == 0)
 g.elapsed = 67.9
 g.mission_phase = 1
 g.mission_time = 11.0
 g.hearts = 1
 g.score = 1284
 g.update_hud()
 assert("Last heart  Pts 1,284" in g.hud.text)
 g.options.buttons = true
 g.stats["mission"] = {"best": 0, "distance": 300, "treats": 20, "seconds": 18, "runs": 1}
 g.toggle_pause()
 assert(g.message.text.ends_with("Phase 2 / 3: Frost Crossing\nDodge until Guardian wakes: 7s\nLast heart · 1,284 pts · Elapsed 1m 07s\nArch: SLIDE or Down.\nLow block: JUMP or Space."))
 g.open_settings()
 var settings := g.popup_stack.back().get_child(0).get_child(0) as VBoxContainer
 var movement: CheckButton
 for child in settings.get_children():
  if child is CheckButton and child.text == "Movement buttons": movement = child
 assert(movement != null)
 movement.button_pressed = false
 assert(g.message.text.ends_with("Arch: swipe down or Down key.\nLow block: swipe up or Space."), g.message.text)
 movement.button_pressed = true
 assert(g.message.text.ends_with("Arch: SLIDE or Down.\nLow block: JUMP or Space."), g.message.text)
 settings.get_child(1).pressed.emit()
 await process_frame
 assert(g.paused and g.mission_time == 11.0 and g.elapsed == 67.9 and g.score == 1284)
 assert_pause_back(g)
 g._process(2)
 assert(g.mission_time == 11.0 and g.elapsed == 67.9)
 g.on_action()
 assert(not g.paused and g.mission_time == 11.0 and g.score == 1284)
 var frost_obstacles := []
 for fixture in [["beam", g.lane, -6.0], ["low", g.lane, -3.0], ["beam", (g.lane + 1) % 3, -1.0], ["beam", g.lane, 0.5]]:
  var obstacle = g.box(Vector3.ONE, Vector3(g.LANES[fixture[1]], 0.6, fixture[2]), Color.WHITE)
  obstacle.set_meta("kind", fixture[0])
  obstacle.set_meta("lane", fixture[1])
  frost_obstacles.append(obstacle)
  g.entities.append(obstacle)
 g.banner_time = 0.0
 g.update_hud()
 assert(g.message.text == "Low block ahead: JUMP or Space.\nArch: SLIDE or Down.", g.message.text)
 var frost_x: float = g.player.position.x
 g.player.position.x = g.LANES[(g.lane + 1) % 3]
 g.update_hud()
 assert(g.message.text == g.mission_frost_controls(), g.message.text)
 g.player.position.x = frost_x
 g.toggle_pause()
 assert(g.message.text.ends_with("Low block ahead: JUMP or Space.\nArch: SLIDE or Down."))
 g._process(1.0)
 assert(frost_obstacles[1].position.z == -3.0 and g.mission_time == 11.0)
 g.on_action()
 assert(g.message.text == "Low block ahead: JUMP or Space.\nArch: SLIDE or Down.", g.message.text)
 frost_obstacles[1].position.z = -9.0
 g.options.buttons = false
 g.toggle_pause()
 assert(g.message.text.ends_with("Arch ahead: swipe down or Down key.\nLow block: swipe up or Space."))
 g.on_action()
 assert(g.message.text == "Arch ahead: swipe down or Down key.\nLow block: swipe up or Space.", g.message.text)
 for obstacle in frost_obstacles:
  g.entities.erase(obstacle)
  obstacle.queue_free()
 for crossing in [[0.0, "Dodge until Guardian wakes: 18s", 18], [14.9, "Dodge until Guardian wakes: 4s", 4], [15.0, "Guardian wakes 3s after resume.", 3], [17.2, "Guardian wakes 1s after resume.", 1]]:
  g.mission_time = crossing[0]
  g.toggle_pause()
  assert(crossing[1] in g.message.text)
  assert(g.message.text.ends_with("Arch: swipe down or Down key.\nLow block: swipe up or Space."))
  assert_pause_back(g)
  g._process(2)
  assert(g.mission_phase == 1 and g.mission_time == crossing[0])
  for destination in ["menu", "restart"]:
   g.request_discard(destination)
   var expected := "Keep Run: Guardian wakes in %ds." % crossing[2]
   assert(g.message.text.split("\n")[1] == expected, g.message.text)
   assert(g.message.text.begins_with("Restart Mission from the mochi hunt?" if destination == "restart" else "Exit Frost Crossing to the menu?"))
   assert(g.message.text.ends_with("Gather all 6 mochi again." if destination == "restart" else "Next Mission: gather all 6 mochi again."))
   assert_pause_back(g)
  g._process(2)
  assert(g.mission_phase == 1 and g.mission_time == crossing[0])
  g.on_action()
  assert(not g.paused and g.mission_time == crossing[0])
 g.mission_time = 11.0
 g.hearts = 2
 g.stats["mission"] = {"best": 1500, "distance": 0, "treats": 0, "seconds": 0, "runs": 0}
 g.toggle_pause()
 assert("Hearts 2 · 1,284 pts · Elapsed 1m 07s\nArch: swipe down or Down key.\nLow block: swipe up or Space." in g.message.text)
 g.hearts = 1
 g.options.buttons = true
 g.request_discard("menu")
 assert(g.message.text == "Exit Frost Crossing to the menu?\nKeep Run: Guardian wakes in 7s.\nNext Mission: gather all 6 mochi again.")
 assert_pause_back(g)
 g.on_action()
 assert(not g.paused and g.mission_phase == 1 and g.mission_time == 11.0)
 g.toggle_pause()
 g.request_discard("menu")
 g.request_discard("menu")
 assert(not g.running and not g.paused)
 g.mode = "mission"
 g.start_level()
 assert(g.mission_phase == 0 and g.mission_cores == 0 and g.mission_time == 0.0)
 g.toggle_pause()
 g.request_discard("menu")
 assert(not "Your next Mission" in g.message.text)
 g.on_action()
 g.elapsed = 12.0
 g.mission_cores = 5
 g.toggle_pause()
 g.request_discard("menu")
 g.request_discard("menu")
 assert(not g.running and g.mode == "mission" and g.action.text == "START MISSION")
 g.on_action()
 assert(g.running and g.mission_cores == 0 and g.elapsed == 0.0)
 for gold_case in [["normal", 173.0, 7, "Gold: 77m and 3 treats to go"], ["chase", 272.0, 9, "Gold: 1 treat to go"], ["easy", 249.9, 10, "Gold: 1m to go"], ["hard", 250.0, 10, "Gold goal met!"]]:
  g.mode = gold_case[0]
  g.start_level()
  g.banner_time = 0.01
  g._process(0.1)
  assert(g.message.text.is_empty(), "start banner has cleared before pausing")
  g.distance = gold_case[1]
  g.collected = gold_case[2]
  g.shield = g.mode == "hard"
  g.elapsed = 64.9 if g.mode == "hard" else 16.9
  var elapsed_at_pause: float = g.elapsed
  g.toggle_pause()
  assert(g.message.text.ends_with(gold_case[3]))
  if g.mode != "chase":
   # C2031: the mode line names the endless mode's pace, like the picker.
   assert(g.message.text.split("\n")[1] == "%s · %s" % [g.display_mode_with_pace(g.mode), "Shield blocks 1 hit" if g.shield else "No shield"])
   assert(g.message.text.split("\n")[3].begins_with("Time %s · " % ("1m 04s" if g.mode == "hard" else "16s")))
  g._process(2.0)
  assert(g.elapsed == elapsed_at_pause)
  assert_pause_back(g)
  g.on_action()
  assert(not g.paused and g.distance == gold_case[1] and g.collected == gold_case[2] and g.shield == (g.mode == "hard"))
 for gold_discard in [["easy", 0.0, 1, "Keep Run: 250m and 9 treats to Gold."], ["normal", 0.0, 0, "Your current attempt will end."], ["normal", 224.9, 9, "Keep Run: 26m and 1 treat to Gold."], ["normal", 225.0, 9, "Keep Run: 25m and 1 treat to Gold."], ["easy", 249.9, 10, "Keep Run: 1m to Gold."], ["hard", 260.0, 7, "Keep Run: 3 treats to Gold."], ["hard", 260.0, 8, "Keep Run: 2 treats to Gold."], ["normal", 225.0, 8, "Keep Run: 25m and 2 treats to Gold."], ["normal", 224.9, 8, "Keep Run: 26m and 2 treats to Gold."], ["chase", 272.0, 9, "Keep Run: 1 treat to Gold."]]:
  g.mode = gold_discard[0]
  g.start_level()
  g.distance = gold_discard[1]
  g.collected = gold_discard[2]
  for destination in ["menu", "restart"]:
   g.toggle_pause()
   g.request_discard(destination)
   assert(g.message.text.split("\n")[1] == gold_discard[3], g.message.text)
   assert("Your Gold will count" not in g.message.text)
   assert_pause_back(g)
   g.on_action()
   assert(g.distance == gold_discard[1] and g.collected == gold_discard[2] and not g.run_goal)
 g.mode = "normal"
 g.start_level()
 g.magnet_time = 1.7
 g.chain = 2
 g.chain_time = 3.5
 g.toggle_pause()
 assert("Magnet 1.7s" in g.message.text and g.message.text.ends_with("Next treat: +25 pts within 3.5s."))
 assert_pause_back(g)
 g._process(0.4)
 assert(g.magnet_time == 1.7 and g.chain_time == 3.5)
 g.on_action()
 for expiry in [[0.04, 0.07, "Magnet <0.1s", "Next treat: +25 pts · <0.1s left."], [0.1, 0.1, "Magnet 0.1s", "Next treat: +25 pts within 0.1s."], [0.0, 0.07, "1 treat to magnet (<0.1s)", ""], [0.0, 0.0, "", ""]]:
  g.magnet_time = expiry[0]; g.chain_time = expiry[1]
  g.toggle_pause()
  assert((expiry[2] in g.message.text) if not expiry[2].is_empty() else ("to magnet" not in g.message.text and "Magnet " not in g.message.text))
  assert((expiry[3] in g.message.text) if not expiry[3].is_empty() else "+25 pts" not in g.message.text)
  g._process(0.4)
  assert(g.magnet_time == expiry[0] and g.chain_time == expiry[1])
  g.on_action()
 for destination in ["menu", "restart"]:
  g.mode = "normal";g.start_level();g.spawn_time = 999.0
  for example in [[1, 2.4, 0.0, "Your current attempt will end."], [2, 0.0, 0.0, "Your current attempt will end."], [2, 2.4, 1.7, "Your current attempt will end."], [2, 2.4, 0.0, "Keep Run: 1 treat to a magnet."]]:
   g.chain = example[0];g.chain_time = example[1];g.magnet_time = example[2]
   g.toggle_pause();g.request_discard(destination)
   assert(g.message.text.split("\n")[1] == example[3])
   g._process(0.2)
   assert(g.chain == example[0] and g.chain_time == example[1] and g.magnet_time == example[2])
   g.on_action()
  var third = g.box(Vector3.ONE, Vector3(g.LANES[g.lane],1.0,0.65), Color.WHITE)
  third.set_meta("kind", "orb")
  g.entities.append(third);g._process(0.016)
  assert(g.chain == 0 and g.magnet_time > 0.0 and g.chain_bonus == 25)
 g.mode = "chase"
 g.start_level()
 for gap in [5.99, 6.0]:
  g.shadow_gap = gap
  g.toggle_pause()
  assert(g.message.text.ends_with("Grab treats to push Shadow back.") == (gap < 6.0))
  assert_pause_back(g)
  g.on_action()
  assert(g.shadow_gap == gap)
 g.shadow_gap = 4.2
 g.elapsed = 14.0
 g.shield = true
 g.magnet_time = 1.4
 g.chain = 2
 g.chain_time = 3.0
 g.toggle_pause()
 assert("Shield blocks 1 hit · Magnet 1.4s\nNext treat: +25 pts within 3.0s." in g.message.text)
 assert(g.message.text.ends_with("Grab treats. Shield won't stop Shadow."))
 assert_pause_back(g)
 g.on_action()
 g.chain_time = 0.7
 g.toggle_pause()
 assert("Next treat: +25 pts within 0.7s." in g.message.text)
 g.on_action()
 g.chain_time = 0.0
 g.toggle_pause()
 assert("Next treat: +25 pts" not in g.message.text)
 g.on_fresh_pressed()
 assert(g.message.text == "Restart the Chase?\nKeep Run: Shadow close. Grab treats.\nShadow: 4.2m now, 20m on restart.\nRestart loses shield and magnet.")
 assert(is_equal_approx(g.shadow_gap, 4.2) and g.elapsed == 14.0)
 assert_pause_back(g)
 g.on_action()
 assert(not g.paused and is_equal_approx(g.shadow_gap, 4.2) and g.elapsed == 14.0)
 assert(g.shield and is_equal_approx(g.magnet_time, 1.4), "Keep Run retains both pickups")
 for buffs in [[true, 0.0, "Restart loses your shield."], [false, 1.4, "Restart loses your magnet."], [false, 0.0, "Shadow: 4.2m now, 20m on restart."]]:
  g.shield = buffs[0]
  g.magnet_time = buffs[1]
  g.toggle_pause()
  g.on_fresh_pressed()
  assert(g.message.text.ends_with(buffs[2]))
  assert_pause_back(g)
  g.on_action()
 g.shield = true
 g.magnet_time = 1.4
 g.hearts = 1
 g.toggle_pause()
 g.on_fresh_pressed()
 assert(g.message.text.ends_with("Restart loses shield and magnet.\nRestart refills to 3 hearts."))
 assert(g.hearts == 1)
 assert_pause_back(g)
 g.on_action()
 assert(g.hearts == 1 and not g.paused)
 for buffs in [[true, 1.4, "Exit loses shield and magnet."], [true, 0.0, "Exit loses your shield."], [false, 1.4, "Exit loses your magnet."], [false, 0.0, "Keep Run: Shadow close. Grab treats."]]:
  g.shield = buffs[0]
  g.magnet_time = buffs[1]
  g.toggle_pause()
  g.request_discard("menu")
  assert(g.message.text.ends_with(buffs[2]))
  assert_pause_back(g)
  g.on_action()
  assert(not g.paused and g.shield == buffs[0] and is_equal_approx(g.magnet_time, buffs[1]))
 g.shield = true
 g.magnet_time = 1.4
 g.toggle_pause()
 g.on_fresh_pressed()
 g.on_fresh_pressed()
 assert(g.hearts == g.STARTING_HEARTS)
 assert(not g.paused and g.running and g.mode == "chase" and g.shadow_gap == 20.0 and g.elapsed == 0.0)
 assert(not g.shield and g.magnet_time == 0.0, "Confirmed restart clears both pickups")
 g.shield = true
 g.magnet_time = 1.4
 g.elapsed = 12.0
 g.toggle_pause()
 g.request_discard("menu")
 g.request_discard("menu")
 assert(not g.running and not g.paused and g.mode == "chase")
 g.on_action()
 assert(g.running and g.mode == "chase" and not g.shield and g.magnet_time == 0.0)
 g.mode = "story"
 g.level = 5
 g.pieces = g.PIECES.duplicate()
 g.start_level()
 g.elapsed = 30.0
 g.boss_clock = 2.39
 for hp in [3, 2, 1]:
  g.boss_hp = hp
  for destination in ["menu", "restart"]:
   g.toggle_pause()
   g.request_discard(destination)
   var expected: String = {3: "Keep Run: 3 hits to beat the Guardian.", 2: "Keep Run: 2 hits to beat the Guardian.", 1: "Keep Run: 1 hit to beat the Guardian."}[hp]
   assert(g.message.text.split("\n")[1] == expected)
   assert(("Checkpoint kept: Guanghan Palace." in g.message.text) == (destination == "menu"))
   assert(g.message.text.ends_with("5 of 5 bridge pieces kept."))
   assert_pause_back(g)
   g._process(0.5)
   assert(g.boss_clock == 2.39 and g.boss_hp == hp)
   g.on_action()
   assert(not g.paused and g.level == 5 and g.pieces == g.PIECES and g.boss_hp == hp)
 # Endless pauses name a lead over the saved best only above the whole-point best.
 for endless_mode in ["easy", "normal", "hard", "chase"]:
  g.mode = endless_mode
  g.stats[endless_mode] = {"best": 20, "distance": 300, "treats": 20, "seconds": 18, "runs": 1}
  g.start_level()
  g.set_process(false)
  for points in [20.0, 20.99, 21.0, 25.0]:
   g.score = points
   g.toggle_pause()
   assert(("Best matched · 1 pt to beat it" in g.message.text) == (points < 21.0))
   assert(("1 pt over best." in g.message.text) == (points == 21.0) and ("5 pts over best." in g.message.text) == (points == 25.0) and g.stats[endless_mode].best == 20)
   g.toggle_pause()
  g.stats[endless_mode].best = 0
  g.score = 25.0
  g.toggle_pause()
  assert(not "over best" in g.message.text)
  g.toggle_pause()
 # Mission pauses outside the Guardian fight name a lead over the saved best too.
 g.mode = "mission"
 g.stats["mission"] = {"best": 20, "distance": 300, "treats": 20, "seconds": 18, "runs": 1}
 g.start_level()
 g.set_process(false)
 for points in [20.0, 21.0, 25.0]:
  g.score = points
  g.toggle_pause()
  assert(("Best matched · 1 pt to beat it" in g.message.text) == (points == 20.0) and ("1 pt over best." in g.message.text) == (points == 21.0) and ("5 pts over best." in g.message.text) == (points == 25.0) and g.stats.mission.best == 20)
  g.toggle_pause()
 # Story levels after the first compare the live score with the saved Story best.
 g.mode = "story"
 g.stats["story"] = {"best": 20, "distance": 300, "treats": 20, "seconds": 18, "runs": 1}
 g.level = 1
 g.start_level()
 g.set_process(false)
 for points in [19.0, 20.0, 21.0, 25.0]:
  g.score = points
  g.toggle_pause()
  assert(("Best matched · 1 pt to beat it" in g.message.text) == (points == 20.0) and ("1 pt over best." in g.message.text) == (points == 21.0) and ("5 pts over best." in g.message.text) == (points == 25.0) and g.stats.story.best == 20)
  g.toggle_pause()
 # Shadow Comet pauses use the same saved Story best.
 g.stats["story"] = {"best": 20, "distance": 300, "treats": 20, "seconds": 18, "runs": 1}
 g.level = 4
 g.start_level()
 g.set_process(false)
 for points in [19.0, 20.0, 21.0, 25.0]:
  g.score = points
  g.toggle_pause()
  assert(("Best matched · 1 pt to beat it" in g.message.text) == (points == 20.0) and ("1 pt over best." in g.message.text) == (points == 21.0) and ("5 pts over best." in g.message.text) == (points == 25.0) and g.stats.story.best == 20)
  g.toggle_pause()
 # Guardian pauses name the same Story and Mission best leads, but not during Starlight.
 for guardian_mode in ["story", "mission"]:
  g.mode = guardian_mode
  g.stats[guardian_mode] = {"best": 20, "distance": 300, "treats": 20, "seconds": 18, "runs": 1}
  g.level = 5
  g.start_level()
  g.set_process(false)
  if guardian_mode == "mission": g.mission_phase = 2
  g.boss_hp = 3
  for points in [19.0, 20.0, 21.0, 25.0]:
   g.score = points
   g.toggle_pause()
   assert(("Best matched · 1 pt to beat it" in g.message.text) == (points == 20.0) and ("1 pt over best." in g.message.text) == (points == 21.0) and ("5 pts over best." in g.message.text) == (points == 25.0) and g.stats[guardian_mode].best == 20)
   g.toggle_pause()
 # Within 10% below the saved best, every pause lead mode names the gap.
 for near_mode in ["easy", "normal", "hard", "chase", "mission", "story"]:
  g.mode = near_mode
  g.stats[near_mode] = {"best": 100, "distance": 300, "treats": 20, "seconds": 18, "runs": 1}
  g.level = 1 if near_mode == "story" else 0
  g.start_level()
  g.set_process(false)
  for points in [89.0, 90.0, 99.0]:
   g.score = points
   g.toggle_pause()
   assert(("%d pts to beat best." % int(101 - points) in g.message.text) == (points >= 90.0) and not "over best" in g.message.text and g.stats[near_mode].best == 100)
   assert(("Best: 100 pts." in g.message.text) == (points < 90.0))
   g.toggle_pause()
 # Starlight scores already include the star bonus, so the pause names the same lead.
 for starlight_mode in ["story", "mission"]:
  g.mode = starlight_mode
  g.stats[starlight_mode] = {"best": 20, "distance": 300, "treats": 20, "seconds": 18, "runs": 1}
  g.level = 5
  g.start_level()
  g.set_process(false)
  g.finale = true
  g.boss_hp = 0
  g.finale_stars = 2
  if starlight_mode == "mission": g.mission_phase = 2
  for points in [19.0, 20.0, 25.0]:
   g.score = points
   g.toggle_pause()
   assert(("Best matched · 1 pt to beat it" in g.message.text) == (points == 20.0) and ("5 pts over best." in g.message.text) == (points == 25.0) and "2 stars caught" in g.message.text and g.stats[starlight_mode].best == 20)
   g.toggle_pause()
 # One-point campaign pauses use singular grammar.
 for singular_mode in ["mission", "story"]:
  g.mode = singular_mode
  g.stats.erase(singular_mode)
  g.level = 1 if singular_mode == "story" else 0
  g.start_level()
  g.set_process(false)
  g.score = 1.0
  g.toggle_pause()
  assert("1 pt" in g.message.text and not "1 pts" in g.message.text, g.message.text)
  g.toggle_pause()
 # The Daily pause totals use the same units on new runs and replays.
 g.mode = "daily"
 g.stats.erase("daily")
 for replay in [false, true]:
  g.stats["daily_last_date"] = g.daily_date() if replay else ""
  g.stats["daily_streak"] = 1 if replay else 0
  g.start_level()
  g.set_process(false)
  g.collected = 0
  for points in [0, 1, 2]:
   g.score = float(points)
   g.toggle_pause()
   assert("%d %s · %sm · 0 treats" % [points, "pt" if points == 1 else "pts", g.format_result_number(int(g.distance))] in g.message.text, g.message.text)
   assert(g.running and g.paused and not g.stats.has("daily"))
   g.toggle_pause()
 # C2023: the pause card names the gap to the previous run of the same mode.
 g.mode = "normal"
 g.history = [{"mode": "normal", "score": 1000, "distance": 200, "treats": 5, "seconds": 60}]
 g.start_level()
 g.set_process(false)
 g.score = 1200.0
 g.toggle_pause()
 assert("200 pts over your last run." in g.message.text, g.message.text)
 g.toggle_pause()
 g.score = 900.0
 g.toggle_pause()
 assert("100 pts under your last run." in g.message.text, g.message.text)
 g.toggle_pause()
 g.score = 1000.0
 g.toggle_pause()
 assert("Matched your last run." in g.message.text, g.message.text)
 g.toggle_pause()
 g.history = []
 g.toggle_pause()
 assert(not "last run" in g.message.text, g.message.text)
 g.toggle_pause()
 # C2028: when the last run is also the saved best, the card says it once.
 g.stats["normal"] = {"best": 1000, "distance": 200}
 g.history = [{"mode": "normal", "score": 1000, "distance": 200, "treats": 5, "seconds": 60}]
 g.score = 1200.0
 g.toggle_pause()
 assert("200 pts over best." in g.message.text, g.message.text)
 assert(not "over your last run" in g.message.text, g.message.text)
 g.toggle_pause()
 g.stats.erase("normal")
 g.history = []
 # A visible tape names the gap as well as the target; reaching the whole
 # meter does not yet beat the recorded distance.
 g.mode = "normal"
 g.stats.normal = {"best":1000, "distance":240, "runs":4}
 for item in [[150.0, "Gold tape at 240m."], [227.2, "Gold tape at 240m · 13m ahead."], [239.9, "Gold tape at 240m · 1m ahead."], [240.8, "Gold tape reached · 1m to beat best."], [241.0, "Gold tape at 240m · passed."]]:
  g.distance = item[0]
  assert(g.pause_tape_line().strip_edges() == item[1], g.pause_tape_line())
 assert(g.stats.normal.distance == 240)
 # Distance-only profiles still have a record tape, even without a score.
 g.stats.normal = {"distance": 240, "runs": 4}
 g.distance = 227.2
 g.toggle_pause()
 assert("Gold tape at 240m · 13m ahead." in g.message.text and "Best: 0" not in g.message.text)
 g.toggle_pause()
 g.stats.erase("normal")
 g.toggle_pause()
 assert("Gold tape" not in g.message.text and "Best: 0" not in g.message.text)
 g.toggle_pause()
 # Preview a new distance best without writing it until the player confirms.
 for discard in [["chase", "restart"], ["normal", "menu"]]:
  g.mode = discard[0]
  g.stats[g.mode] = {"best": 3500, "distance": 200, "treats": 10, "seconds": 30, "runs": 4}
  g.start_level()
  g.set_process(false)
  g.elapsed = 20.0
  g.distance = 200.8
  g.score = 1010
  g.toggle_pause()
  g.request_discard(discard[1])
  assert(not "New distance best" in g.message.text and g.stats[g.mode].runs == 4, g.message.text)
  g.on_action()
  g.distance = 241.7
  g.toggle_pause()
  g.request_discard(discard[1])
  assert("New distance best of 241m still counts." in g.message.text and g.stats[g.mode].distance == 200, g.message.text)
  g.request_discard(discard[1])
  assert(g.stats[discard[0]].distance == 241 and g.stats[discard[0]].runs == 5)
  assert(g.running == (discard[1] == "restart"))
 # The short post-hit window should be visible while frozen, but not promise
 # protection from the Shadow or round time up.
 g.mode = "chase"
 g.start_level()
 g.spawn_time = 999.0
 g.guard = 0.597
 g.toggle_pause()
 assert("Hit protection: 0.5s · Doesn't stop Shadow." in g.message.text)
 g._process(0.4)
 assert(g.guard == 0.597)
 g.toggle_pause()
 g.guard = 0.059
 g.toggle_pause()
 assert("Hit protection: <0.1s · Doesn't stop Shadow." in g.message.text)
 g.toggle_pause()
 g._process(0.08)
 g.toggle_pause()
 assert(not "Hit protection" in g.message.text)
 # Changing the touch layout does not require resuming Story to get accurate controls.
 g.mode = "story"
 for chapter in [3, 5]:
  g.level = chapter
  g.pieces = g.PIECES.slice(0, chapter)
  g.options.buttons = true
  g.start_level()
  if chapter == 3: g.begin_unlock()
  g._process(1.0 / 60.0)
  g.toggle_pause()
  var original_summary: String = g.message.text
  var original_clock: float = g.elapsed
  g.open_settings()
  var popup: PanelContainer = g.popup_stack.back()
  var layout_toggle: CheckButton
  for child in popup.get_child(0).get_child(0).get_children():
   if child is CheckButton and child.text == "Movement buttons": layout_toggle = child
  assert(layout_toggle != null and layout_toggle.button_pressed)
  layout_toggle.button_pressed = false
  assert("swipe up" in g.message.text and "swipe up" not in original_summary)
  layout_toggle.button_pressed = true
  assert(g.message.text == original_summary)
  popup.queue_free()
  await process_frame
  assert(g.paused and g.elapsed == original_clock)
  g.request_discard("restart")
  var confirmation: String = g.message.text
  g.open_settings()
  popup = g.popup_stack.back()
  for child in popup.get_child(0).get_child(0).get_children():
   if child is CheckButton and child.text == "Movement buttons": layout_toggle = child
  layout_toggle.button_pressed = false
  assert(g.discard_pending == "restart" and g.message.text == confirmation)
  popup.queue_free()
  await process_frame
 # C2198: a pause card longer than its slot pushes the buttons down and keeps
 # clear of them instead of drawing over the Resume button.
 g.mode = "chase"
 g.stats["chase"] = {"best": 4200, "distance": 640, "treats": 30, "seconds": 70, "runs": 4}
 g.start_level()
 g.set_process(false)
 g.score = 2600.0
 g.distance = 512.0
 g.elapsed = 61.0
 g.shadow_gap = 8.2
 g.closest_shadow_gap = 6.1
 g.guard = 1.2
 g.magnet_time = 1.5
 g.toggle_pause()
 var pause_font: Font = g.message.get_theme_default_font()
 var pause_fs: int = g.message.get_theme_font_size("font_size")
 var pause_lines: int = g.message.get_line_count()
 var pause_text_h: float = pause_font.get_height(pause_fs) * pause_lines + g.message.get_theme_constant("line_spacing") * maxi(0, pause_lines - 1)
 assert(pause_lines >= 9, "the long card is the case under test: %d lines" % pause_lines)
 assert(g.action.get_global_rect().position.y - (g.message.position.y + pause_text_h) >= 8.0, "a long pause card keeps clear of its buttons")
 assert(g.message.position.y >= g.hud.position.y + g.hud.get_minimum_size().y, "the summary stays below the live HUD chip")
 assert(g.action.get_global_rect().end.y <= root.get_visible_rect().size.y)
 g.toggle_pause()
 # C2402: a hidden browser tab hands back the whole absence as one delta. The
 # web-only clamp keeps that step at a tenth of a second; a normal frame and a
 # desktop step are untouched, which is what keeps the suite's own hand-stepped
 # clocks working.
 assert(g.step_after_gap(30.0, 30000, true) == 0.1, "a tab-away frame is clamped on the web")
 assert(g.step_after_gap(0.016, 16, true) == 0.016, "an ordinary web frame is untouched")
 assert(g.step_after_gap(30.0, 30000, false) == 30.0, "desktop stepping is untouched")
 assert(g.step_after_gap(0.5, 900, true) == 0.5, "a sub-second gap on the web is untouched")
 print("PASS pause discard confirmation, keep run, restart checkpoint, menu, one-attempt accounting, long-card clearance and the tab-away frame clamp")
 quit()
