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
 var replay := OS.get_cmdline_user_args()[3] == "replay"
 var clear_date: String = g.daily_date() if replay else g.date_days_ago(1)
 g.stats["daily_last_date"] = clear_date
 g.stats["daily_streak"] = 4
 g.start_level()
 for i in range(8): await process_frame
 g.set_process(false)
 g.elapsed = 18.0
 g.distance = 146.0
 g.score = 2011.0
 g.collected = 8
 g.update_hud()
 g.toggle_pause()
 g.menu_button.pressed.emit()
 for i in range(8): await process_frame
 assert(g.running and g.paused and g.mode == "daily" and g.stats.daily_streak == 4 and g.stats.daily_last_date == clear_date and g.distance == 146.0)
 assert(g.menu_button.text == "DISCARD & EXIT TO MENU?" and g.action.text == "KEEP RUN")
 assert(g.message.text.split("\n")[0] == OS.get_cmdline_user_args()[2])
 print("STATUS ", g.message.text.replace("\n", " | "))
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
