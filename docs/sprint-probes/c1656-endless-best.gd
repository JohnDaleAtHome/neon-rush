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
 g.mode = "hard"
 g.level = 0
 g.start_level()
 for i in range(8): await process_frame
 g.set_process(false)
 g.elapsed = 18.0
 g.distance = 161.0
 g.score = 1401.0
 g.stats["hard"] = {"best": 1100, "runs": 3}
 g.collected = 6
 g.update_hud()
 g.toggle_pause()
 g.menu_button.pressed.emit()
 for i in range(8): await process_frame
 assert(g.running and g.paused and g.mode == "hard" and g.distance == 161.0 and g.collected == 6)
 assert(g.menu_button.text == "DISCARD & EXIT TO MENU?" and g.action.text == "KEEP RUN")
 assert(OS.get_cmdline_user_args()[2] in g.message.text)
 print("STATUS ", g.message.text.replace("\n", " | "))
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
