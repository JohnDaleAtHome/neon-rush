extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.options.sound = false
 g.options.light = true
 g.options.motion_system = false
 g.options.motion = true
 g.mode = "story"
 g.level = 5
 g.pieces = g.PIECES.duplicate()
 g.start_level()
 g.set_process(false)
 g.rng.seed = 1660
 seed(1660)
 for i in range(8): await process_frame
 g.set_process(false)
 g.spawn_time = 99.0
 g.boss_hp = 1
 g.boss_clock = 2.39
 g._process(0.02)
 g.lane = g.boss_lane
 g.player.position.x = g.LANES[g.lane]
 g.boss.position.x = g.player.position.x
 g.input_action(3)
 for i in range(18): g._process(1.0 / 60.0)
 assert(g.finale and g.boss_hp == 0)
 var near_end := OS.get_cmdline_user_args()[3] == "near"
 var age_goal := 3.4 if near_end else 0.9
 while g.star_storm.age < age_goal: g._process(1.0 / 60.0)
 var age: float = g.star_storm.age
 assert(g.starlight_seconds_left() == (2 if near_end else 5))
 g.toggle_pause()
 if near_end: g.menu_button.pressed.emit()
 else: g.fresh_button.pressed.emit()
 for i in range(8): await process_frame
 assert(g.running and g.paused and g.mode == "story" and g.finale and g.boss_hp == 0 and g.star_storm.age == age and g.pieces.size() == 5)
 assert(g.action.text == "KEEP RUN")
 assert(g.menu_button.text == "DISCARD & EXIT TO MENU?" if near_end else g.fresh_button.text == "DISCARD & RESTART?")
 assert(OS.get_cmdline_user_args()[2] in g.message.text)
 print("STATUS ", g.message.text.replace("\n", " | "))
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
