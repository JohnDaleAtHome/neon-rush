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
 g.mode = "chase"
 g.level = 0
 g.start_level()
 for i in range(8): await process_frame
 g.set_process(false)
 g.elapsed = 12.0
 g.distance = 65.0
 g.shadow_gap = 5.4
 g.shield = true
 g.magnet_time = 1.4
 g.toggle_pause()
 g.menu_button.pressed.emit()
 for i in range(8): await process_frame
 assert(g.running and g.paused and g.mode == "chase" and g.shield and is_equal_approx(g.magnet_time, 1.4))
 assert(g.menu_button.text == "DISCARD & EXIT TO MENU?" and g.action.text == "KEEP RUN")
 assert(OS.get_cmdline_user_args()[2] in g.message.text)
 print("STATUS ", g.message.text.replace("\n", " | "))
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
