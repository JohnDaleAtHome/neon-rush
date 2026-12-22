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
 g.mode = "normal"
 g.level = 0
 g.start_level()
 for i in range(8): await process_frame
 g.set_process(false)
 g.spawn_time = 99.0
 g.elapsed = 18.0
 g.distance = 251.0
 g.collected = 10
 g._process(1.0 / 60.0)
 assert(g.run_goal and g.gold_unlocked)
 g.toggle_pause()
 g.menu_button.pressed.emit()
 for i in range(8): await process_frame
 assert(g.running and g.paused and g.mode == "normal" and g.run_goal)
 assert(g.menu_button.text == "DISCARD & EXIT TO MENU?" and g.action.text == "KEEP RUN")
 assert(OS.get_cmdline_user_args()[2] in g.message.text)
 print("STATUS ", g.message.text.replace("\n", " | "))
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
