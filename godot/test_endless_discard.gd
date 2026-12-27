extends SceneTree
func _init(): call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.stats.clear()
 g.history.clear()
 g.totals = {"runs":0,"distance":0,"treats":0,"seconds":0}
 for mode in ["easy","normal","hard","chase","mission"]:
  g.mode = mode
  g.start_level()
  g.elapsed = 9.0
  g.score = 800.0
  g.distance = 50.0
  g.collected = 3
  if mode == "mission":
   g.mission_phase = 1
   g.mission_cores = 6
  g.toggle_pause()
  g.request_discard("restart")
  if mode in ["easy", "normal", "hard"]:
   var name := str({"easy": "Chill", "normal": "Classic", "hard": "Rush"}[mode])
   assert(g.message.text == "Restart %s at 0m?\nKeep Run: 200m and 7 treats to Gold.\n800 pts will set your first record." % name)
   assert(g.running and g.paused and g.distance == 50.0 and g.collected == 3)
  if mode == "chase":
   assert("800 pts will set your first record." in g.message.text and "20m on restart." in g.message.text)
  if mode == "mission":
   assert(g.message.text == "Restart Mission from the mochi hunt?\nKeep Run: Guardian wakes in 18s.\n800 pts will set your first record.\nGather all 6 mochi again.")
   assert(g.mission_phase == 1 and g.mission_cores == 6 and g.running and g.paused)
  assert(not "Your Gold will count" in g.message.text)
  assert(not g.stats.has(mode))
  g.request_discard("restart")
  assert(g.stats[mode].runs == 1 and g.stats[mode].best == 800)
  assert(g.history[0].outcome == "discarded for restart")
  assert(g.running and not g.paused and g.elapsed == 0)
  if mode in ["easy", "normal", "hard"]: assert(g.mode == mode and g.distance == 0.0 and g.collected == 0)
  if mode == "mission": assert(g.mission_phase == 0 and g.mission_cores == 0)
  g.elapsed = 4.0
  g.distance = 10.0
  g.toggle_pause()
  g.request_discard("menu")
  if mode in ["easy", "normal", "hard"]:
   var name := str({"easy": "Chill", "normal": "Classic", "hard": "Rush"}[mode])
   assert(g.message.text == "Exit %s to the main menu?\nKeep Run: 240m and 10 treats to Gold." % name)
   assert(g.running and g.paused and g.distance == 10.0 and g.stats[mode].runs == 1)
  if mode in ["mission", "chase"]:
   assert(g.message.text.begins_with("Exit %s to the main menu?\n" % g.display_mode(mode).capitalize()))
  g.request_discard("menu")
  assert(g.stats[mode].runs == 2)
  g.return_menu()
  assert(g.stats[mode].runs == 2)
 assert(g.totals.runs == 10 and g.totals.seconds == 65 and g.history.size() == 10)
 g.mode = "normal"
 g.start_level()
 g.elapsed = 1.0
 g.finish_run("test")
 g.finish_run("duplicate")
 assert(g.stats.normal.runs == 3 and g.totals.runs == 11)
 for destination in ["restart", "menu"]:
  g.mode = "normal"
  g.start_level()
  g.spawn_time = 99.0
  g.elapsed = 18.0
  g.distance = 251.0
  g.collected = 10
  g._process(1.0 / 60.0)
  assert(g.run_goal and g.gold_unlocked)
  var prior_golds: int = int(g.stats.normal.get("golds", 0))
  g.toggle_pause()
  g.request_discard(destination)
  assert("Your current attempt will end.\nYour Gold will count in Browser Stats." in g.message.text)
  assert(("New distance best" in g.message.text) == (int(g.distance) > int(g.stats.normal.distance)))
  assert(g.stats.normal.get("golds", 0) == prior_golds)
  g.request_discard(destination)
  assert(g.stats.normal.golds == prior_golds + 1 and g.gold_unlocked)
 for destination in ["restart", "menu"]:
  g.mode = "mission"
  g.start_level()
  g.spawn_time = 99.0
  g.mission_cores = 6
  g._process(1.0 / 60.0)
  for i in range(1081): g._process(1.0 / 60.0)
  assert(g.mission_phase == 2 and not g.finale)
  g.toggle_pause()
  g.request_discard(destination)
  assert(g.message.text.split("\n")[1] == "Keep Run: 4 hits to beat the Guardian.")
  assert(g.paused and g.mission_phase == 2 and g.mission_cores == 6 and g.boss_hp > 0)
  g.on_action()
  assert(not g.paused and g.mission_phase == 2 and g.mission_cores == 6)
  g.boss_clock = 2.39
  for hp in [3, 2, 1]:
   g.boss_hp = hp
   g.toggle_pause()
   g.request_discard(destination)
   assert(g.message.text.split("\n")[1] == ("Keep Run: %d hits to beat the Guardian." % hp if hp > 1 else "Keep Run: 1 hit to beat the Guardian."))
   assert(g.message.text.ends_with("Restart at 0 of 6 mochi." if destination == "restart" else "Your next Mission starts at 0 of 6 mochi."))
   g._process(0.5)
   assert(g.paused and g.boss_hp == hp and g.boss_clock == 2.39 and not g.finale)
   g.on_action()
   assert(not g.paused and g.boss_hp == hp and g.boss_clock == 2.39)
  g._process(0.02)
  g.lane = g.boss_lane
  g.player.position.x = g.LANES[g.lane]
  g.boss.position.x = g.player.position.x
  g.input_action(3)
  for i in range(18): g._process(1.0 / 60.0)
  assert(g.finale and g.boss_hp == 0)
  assert(g.endless_discard_outcome(destination == "restart") == ("Mission cleared · Restarted during Starlight" if destination == "restart" else "Mission cleared · Left Starlight early"))
  var stars := 1 if destination == "menu" else 2
  var previous_score := int(g.score)
  for n in range(stars):
   var star = g.box(Vector3.ONE * 0.5, Vector3(g.player.position.x, 1.0, 0.0), Color.GOLD)
   star.set_meta("kind", "star")
   g.entities.append(star)
  g._process(0.001)
  assert(g.finale_stars == stars and int(g.score) == previous_score + stars * 10)
  var final_score := int(g.score)
  var prior_completions := int(g.stats.mission.get("completions", 0))
  var prior_best := int(g.stats.mission.get("best", 0))
  g.toggle_pause()
  assert(g.fresh_button.text == "END STARLIGHT & RESTART" and g.menu_button.text == "END STARLIGHT & GO TO MENU")
  g.request_discard(destination)
  assert(g.fresh_button.text == "END STARLIGHT & RESTART?" if destination == "restart" else g.menu_button.text == "END STARLIGHT & EXIT?")
  assert(g.cancel_pause_discard())
  assert(g.fresh_button.text == "END STARLIGHT & RESTART" and g.menu_button.text == "END STARLIGHT & GO TO MENU")
  g.request_discard(destination)
  var result_wait: int = maxi(1, ceili(g.star_storm.DURATION - g.star_storm.age))
  assert(g.message.text.split("\n")[1] == "Keep Run: results in %ds." % result_wait)
  var expected_stars := "Score keeps 1 star (+10 pts)." if destination == "menu" else "Score keeps 2 stars (+20 pts)."
  assert(g.message.text.ends_with("Mission clear counts in Browser Stats.\n" + expected_stars))
  var record_phrase := "will set your first record." if prior_best == 0 else "will count as a new best."
  assert((record_phrase in g.message.text) == (final_score > prior_best), g.message.text)
  assert(int(g.stats.mission.get("best", 0)) == prior_best)
  assert(g.stats.mission.get("completions", 0) == prior_completions)
  g.request_discard(destination)
  assert(g.stats.mission.completions == prior_completions + 1)
  assert(g.stats.mission.best == maxi(prior_best, final_score))
  assert(g.history[0].score == final_score and g.history[0].mode == "mission")
  var clear_outcome := "Mission cleared · Left with 1 bonus star" if destination == "menu" else "Mission cleared · Restarted with 2 bonus stars"
  assert(g.history[0].outcome == clear_outcome and clear_outcome in g.stats_csv())
 for example in [["easy", "menu", 0.0, 284.0], ["normal", "restart", 0.8, 1326.0]]:
  g.mode = example[0]
  g.stats.erase(g.mode)
  g.start_level()
  g.elapsed = 12.0
  g.score = example[2]
  g.toggle_pause()
  g.request_discard(example[1])
  assert(not "first record" in g.message.text)
  g.on_action()
  assert(not g.stats.has(g.mode))
  g.score = example[3]
  g.toggle_pause()
  g.request_discard(example[1])
  assert(g.message.text.ends_with("%s pts will set your first record." % g.format_result_number(int(example[3]))))
  g.on_action()
  assert(not g.stats.has(g.mode) and g.running and g.score == example[3])
  g.toggle_pause()
  g.request_discard(example[1])
  g.request_discard(example[1])
  assert(g.stats[g.mode].best == int(example[3]) and g.stats[g.mode].runs == 1)
 for destination in ["restart", "menu"]:
  g.mode = "hard"
  g.start_level()
  var saved_best: int = int(g.stats.hard.best)
  g.elapsed = 10.0
  for sample in [float(saved_best - 1), float(saved_best) + 0.8]:
   g.score = sample
   g.toggle_pause()
   g.request_discard(destination)
   assert(not "will count as a new best" in g.message.text)
   g.on_action()
   assert(g.stats.hard.best == saved_best)
  g.score = float(saved_best + 1010)
  g.toggle_pause()
  g.request_discard(destination)
  assert(g.message.text.ends_with("%s pts will count as a new best." % g.format_result_number(saved_best + 1010)))
  assert(g.stats.hard.best == saved_best)
  g.request_discard(destination)
  assert(g.stats.hard.best == saved_best + 1010)
 for destination in ["menu", "restart"]:
  g.mode = "chase"
  g.start_level()
  var old_best: int = int(g.stats.chase.best)
  g.elapsed = 12.0
  g.shadow_gap = 4.2
  g.shield = true
  g.magnet_time = 1.4
  g.score = float(old_best) + 0.5
  g.toggle_pause()
  g.request_discard(destination)
  assert(not "will count as a new best" in g.message.text)
  g.on_action()
  assert(g.stats.chase.best == old_best and g.shield and g.magnet_time == 1.4)
  g.score = float(old_best + 25)
  g.toggle_pause()
  g.request_discard(destination)
  assert("Keep Run: Shadow close. Grab treats." in g.message.text)
  assert("%s pts will count as a new best." % g.format_result_number(old_best + 25) in g.message.text)
  assert("loses shield and magnet." in g.message.text and g.stats.chase.best == old_best)
  g.request_discard(destination)
  assert(g.stats.chase.best == old_best + 25)
 for destination in ["restart", "menu"]:
  g.mode = "mission"
  g.start_level()
  g.elapsed = 10.0
  var mission_best := int(g.stats.mission.best)
  for offset in [-1.0, 0.9, 1.0]:
   g.score = float(mission_best) + offset
   g.toggle_pause(); g.request_discard(destination)
   assert(("pts will count as a new best." in g.message.text) == (offset >= 1.0))
   assert(int(g.stats.mission.best) == mission_best)
   g.on_action()
  g.toggle_pause(); g.request_discard(destination); g.request_discard(destination)
  assert(int(g.stats.mission.best) == mission_best + 1)
 for sample in [["easy", true, 0.0, "your shield."], ["normal", true, 1.4, "shield and magnet."], ["hard", false, 1.4, "your magnet."], ["hard", false, 0.0, ""]]:
  for destination in ["restart", "menu"]:
   g.mode = sample[0]
   g.start_level()
   g.shield = sample[1]
   g.magnet_time = sample[2]
   g.toggle_pause(); g.request_discard(destination)
   if sample[3] == "": assert(" loses " not in g.message.text)
   else: assert(g.message.text.ends_with("%s loses %s" % ["Restart" if destination == "restart" else "Exit", sample[3]]))
   g.on_action()
   assert(g.running and not g.paused and g.shield == sample[1] and g.magnet_time == sample[2])
   g.toggle_pause(); g.request_discard(destination); g.request_discard(destination)
   if destination == "menu": g.on_action()
   assert(g.running and not g.paused and not g.shield and g.magnet_time == 0.0)
 # A one-point record keeps singular grammar for endless and Daily confirmations.
 for singular_mode in ["normal", "daily"]:
  g.mode = singular_mode
  g.stats.erase(singular_mode)
  g.start_level()
  g.set_process(false)
  g.elapsed = 6.0
  g.score = 1.0
  g.toggle_pause()
  g.request_discard("menu")
  assert(("First Daily score: 1 pt." if singular_mode == "daily" else "1 pt will set your first record.") in g.message.text and not "1 pts" in g.message.text)
  g.update_hud()
  assert(("%s  1 pt" % g.display_mode(singular_mode)) in g.hud.text and not "1 pts" in g.hud.text, g.hud.text)
  g.request_discard("menu")
 # C2196: the fastest Mission clear is saved, named on the card and kept
 # when a later clear is slower.
 g.stats.erase("mission")
 for spec in [[95.0, "", 95], [130.0, "", 95], [80.0, "", 80]]:
  g.mode = "mission"
  g.start_level()
  g.set_process(false)
  g.mission_phase = 2
  g.boss_hp = 0
  g.elapsed = spec[0]
  g.finish_run("The Guardian's lights went out.")
  assert(int(g.stats.mission.get("fastest", 0)) == spec[2], str(g.stats.mission))
 g.mode = "mission"
 g.start_level()
 g.set_process(false)
 g.toggle_pause()
 assert("Fastest clear: 1m 20s to beat." in g.message.text, g.message.text)
 g.toggle_pause()
 print("PASS five endless-mode confirmed discards, restart/menu, totals and no duplicate accounting")
 quit()
