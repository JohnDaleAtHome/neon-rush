extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 g.start_level()
 g.spawn_time = 999
 var hazard = g.box(Vector3.ONE,Vector3(1.4,0,0),Color.WHITE)
 hazard.set_meta("kind","tall")
 g.entities.append(hazard)
 g._process(0.01)
 assert(g.running and g.risk_bonus == 0)
 g._process(0.08)
 assert(g.risk_bonus == 15 and g.pickup_feedback == "+15 NEAR MISS")
 g.toggle_pause()
 assert("Near miss · 4.0s to start an x2 streak." in g.message.text and "Near misses 1." not in g.message.text, g.message.text)
 assert(g.risk_bonus == 15 and g.near_miss_streak == 1)
 g.toggle_pause()
 g._process(0.08)
 assert(g.risk_bonus == 15)
 var far = g.box(Vector3.ONE,Vector3(2.2,0,0),Color.WHITE)
 far.set_meta("kind","tall")
 g.entities.append(far)
 g._process(0.1)
 assert(g.risk_bonus == 15)
 # A quick second near miss shows x2 but still adds only 15 points.
 var next_hazard = g.box(Vector3.ONE,Vector3(1.4,0,0),Color.WHITE)
 next_hazard.set_meta("kind","tall")
 g.entities.append(next_hazard)
 g._process(0.08)
 assert(g.near_miss_streak == 2 and g.pickup_feedback == "+15 NEAR MISS x2")
 assert(g.risk_bonus == 30)
 assert("Near-miss streak x2" in g.pause_near_miss_line())
 var previous_elapsed: float = g.elapsed
 g.elapsed = g.near_miss_last + 3.82
 assert("0.2s left." in g.pause_near_miss_line())
 g.elapsed = g.near_miss_last + 3.984
 assert(g.pause_near_miss_line() == "\nNear-miss streak x2 · <0.1s left.")
 g.near_miss_streak = 1
 assert(g.pause_near_miss_line() == "\nNear miss · <0.1s to start an x2 streak.")
 g.near_miss_streak = 2
 g.elapsed = g.near_miss_last + 4.01
 assert(g.pause_near_miss_line() == "")
 g.elapsed = previous_elapsed
 var help = load("res://scripts/visuals/how_to_play.gd").SECTIONS[5][1]
 assert(g.status_label.text.get_slice(" x", 0) in help)
 assert(g.status_label.text.get_slice(" ", 3) in help)
 g.risk_bonus = 15
 g.collected = 2
 g.chain_bonus = 25
 g.jump_bonus = 20
 g.score = 200
 assert(g.score_breakdown() == "Distance: 40 pts · Treats: 100 pts\n+25\u00a0chain · +20\u00a0jump · +15\u00a0near\u00a0miss")
 g.chain_bonus = 0
 g.jump_bonus = 0
 assert(g.score_breakdown() == "Distance: 85 pts · Treats: 100 pts\n+15\u00a0near\u00a0miss")
 g.risk_bonus = 0
 assert(g.score_breakdown() == "Distance: 100 pts · Treats: 100 pts")
 g.distance = 249
 g.update_hud()
 assert("249 / 250m" in g.progress_label.text)
 g.distance = 224.9
 g.collected = 8
 g.update_hud()
 assert("224 / 250m" in g.progress_label.text, "the distant two-leg goal keeps its original tracker")
 g.distance = 225.0
 g.update_hud()
 assert(g.progress_label.text == "GOLD: 25M + 2 TREATS TO GO" and g.chain_bar.visible)
 g.distance = 249.9
 g.collected = 9
 g.update_hud()
 assert(g.progress_label.text == "GOLD: 1M + 1 TREAT TO GO")
 g.distance = 272.0
 g.collected = 8
 g.update_hud()
 assert(g.progress_label.text == "GOLD: 2 TREATS TO GO")
 g.collected = 9
 g.update_hud()
 assert(g.progress_label.text == "GOLD: 1 TREAT TO GO" and g.chain_bar.visible)
 g.collected = 10
 g.distance = 249.9
 g.update_hud()
 assert(g.progress_label.text == "GOLD: 1M TO GO" and g.chain_bar.visible)
 g.distance = 250
 g.elapsed = 40.0
 g._process(0.01)
 assert(g.run_goal and g.progress_label.text == "GOLD EARNED")
 assert(g.gold_unlocked and g.options.gold and g.message.text.begins_with("GOLD ACCENTS UNLOCKED"))
 # An earned cosmetic stays unlocked but off when the player has turned it off.
 g.options.gold = false
 g.save_options()
 g.start_level()
 g.distance = 250.0
 g.collected = 10
 g._process(0.01)
 assert(g.run_goal and g.gold_unlocked and not g.options.gold)
 assert(g.message.text.begins_with("GOLD EARNED"))
 var stored: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("user://options.json"))
 assert(stored.gold_unlocked and not stored.gold)
 # C2195: the run's best streak is now the mode's record to chase.
 g.mode = "normal"
 g.stats.erase("normal")
 g.start_level()
 g.spawn_time = 999
 assert(g.best_near_miss_record == 0 and not g.streak_record_announced)
 for i in range(3):
  var record_hazard: Node3D = g.box(Vector3.ONE, Vector3(1.4, 0, 0), Color.WHITE)
  record_hazard.set_meta("kind", "tall")
  g.entities.append(record_hazard)
  g._process(0.08)
 assert(g.near_miss_streak == 3 and g.pickup_feedback.ends_with(" · BEST YET"), g.pickup_feedback)
 assert(g.streak_record_announced, "passing the saved streak announces once")
 var record_hazard4: Node3D = g.box(Vector3.ONE, Vector3(1.4, 0, 0), Color.WHITE)
 record_hazard4.set_meta("kind", "tall")
 g.entities.append(record_hazard4)
 g._process(0.08)
 assert(g.near_miss_streak == 4 and not g.pickup_feedback.ends_with(" · BEST YET"), g.pickup_feedback)
 g.finish_run("A tall block took your last heart.")
 assert(int(g.stats.normal.get("near_best", 0)) == 4, str(g.stats.normal))
 assert("best streak x4 · best yet" in g.message.text, g.message.text)
 # A later run that falls short keeps the record and claims nothing.
 g.start_level()
 g.spawn_time = 999
 assert(g.best_near_miss_record == 4)
 for i in range(3):
  var short_hazard: Node3D = g.box(Vector3.ONE, Vector3(1.4, 0, 0), Color.WHITE)
  short_hazard.set_meta("kind", "tall")
  g.entities.append(short_hazard)
  g._process(0.08)
 assert(not g.streak_record_announced and not g.pickup_feedback.ends_with(" · BEST YET"), g.pickup_feedback)
 g.finish_run("A tall block took your last heart.")
 assert(int(g.stats.normal.get("near_best", 0)) == 4 and not "best yet" in g.message.text, g.message.text)
 assert("Best near-miss streak: x4" in g.mode_records_text("normal", g.stats.normal))
 # C2200: the time a run took to meet the gold goal becomes the mode's record.
 g.mode = "normal"
 g.stats.erase("normal")
 for spec in [[100.0, 100], [80.0, 80]]:
  g.start_level()
  g.set_process(false)
  g.distance = 250.0
  g.collected = 10
  g.elapsed = spec[0]
  g._process(0.01)
  assert(g.run_goal and is_equal_approx(g.gold_at, spec[0] + 0.01))
  g.finish_run("A tall block took your last heart.")
  assert(int(g.stats.normal.get("gold_fastest", 0)) == spec[1], str(g.stats.normal))
 g.start_level()
 g.set_process(false)
 g.elapsed = 60.0
 g.finish_run("A tall block took your last heart.")
 assert(int(g.stats.normal.get("gold_fastest", 0)) == 80, "a run without gold leaves the record")
 assert("Gold runs: 2 · fastest 1m 20s" in g.mode_records_text("normal", g.stats.normal), g.mode_records_text("normal", g.stats.normal))
 print("PASS close dodge only, once-per-hazard near miss, score breakdown, run goal, near-miss record and fastest gold")
 quit()
