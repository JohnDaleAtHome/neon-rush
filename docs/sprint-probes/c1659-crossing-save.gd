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
 var sea := OS.get_cmdline_user_args()[3] == "sea"
 g.level = 3 if sea else 2
 g.pieces = g.PIECES.slice(0, g.level)
 g.start_level()
 for i in range(8): await process_frame
 g.set_process(false)
 g.begin_unlock()
 g.unlock_time = 3.0
 g.update_hud()
 g.toggle_pause()
 if sea: g.menu_button.pressed.emit()
 else: g.fresh_button.pressed.emit()
 for i in range(8): await process_frame
 assert(g.running and g.paused and g.unlock and g.unlock_time == 3.0 and g.level == (3 if sea else 2) and g.pieces.size() == g.level)
 assert(g.action.text == "KEEP RUN")
 assert(g.menu_button.text == "DISCARD & EXIT TO MENU?" if sea else g.fresh_button.text == "DISCARD & RESTART?")
 assert(OS.get_cmdline_user_args()[2] in g.message.text)
 print("STATUS ", g.message.text.replace("\n", " | "))
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
