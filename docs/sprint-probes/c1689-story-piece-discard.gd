extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.options.sound = false
 g.options.light = true
 g.options.motion_system = false
 g.options.motion = true
 var restart := args[1] == "restart"
 g.mode = "story"
 g.level = 3 if restart else 2
 g.pieces = g.PIECES.slice(0, g.level)
 g.start_level()
 for i in range(8): await process_frame
 g.set_process(false)
 g.elapsed = 17.0 if restart else 14.0
 g.distance = 184.8
 g.collected = 5
 g.score = 13.0
 g.hearts = 1
 g.update_hud()
 g.toggle_pause()
 if restart: g.fresh_button.pressed.emit()
 else: g.menu_button.pressed.emit()
 for i in range(8): await process_frame
 assert(g.running and g.paused and g.level == (3 if restart else 2) and g.pieces.size() == g.level and g.hearts == 1 and g.action.text == "KEEP RUN")
 assert(g.message.text.split("\n")[1] == args[2], g.message.text)
 assert(g.message.text.ends_with("%d of 5 bridge pieces kept." % g.level))
 assert(g.message.text.contains("Checkpoint kept: Cinnamon Grove.") == not restart)
 print("STATUS ", g.message.text.replace("\n", " | "))
 quit(0 if root.get_viewport().get_texture().get_image().save_png(args[0]) == OK else 1)
