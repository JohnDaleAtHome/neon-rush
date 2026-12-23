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
 g.mode = "daily"
 g.level = 0
 var near_end := OS.get_cmdline_user_args()[3] == "near"
 var clear_date: String = g.date_days_ago(1)
 g.stats["daily_last_date"] = clear_date
 g.stats["daily_streak"] = 4
 g.start_level()
 for i in range(8): await process_frame
 g.set_process(false)
 g.elapsed = 18.0
 var progress := 299.8 if near_end else 281.0
 g.distance = progress
 g.score = 2011.0
 g.collected = 8
 g.update_hud()
 g.toggle_pause()
 if near_end: g.menu_button.pressed.emit()
 else: g.fresh_button.pressed.emit()
 for i in range(8): await process_frame
 assert(g.running and g.paused and g.mode == "daily" and g.stats.daily_streak == 4 and g.stats.daily_last_date == clear_date and g.distance == progress)
 assert(g.action.text == "KEEP RUN")
 assert(g.menu_button.text == "DISCARD & EXIT TO MENU?" if near_end else g.fresh_button.text == "DISCARD & RESTART?")
 assert(OS.get_cmdline_user_args()[2] in g.message.text)
 print("STATUS ", g.message.text.replace("\n", " | "))
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
