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
 g.level = 5
 g.pieces = g.PIECES.duplicate()
 g.start_level()
 for i in range(8): await process_frame
 g.set_process(false)
 g.elapsed = 17.0 if restart else 14.0
 g.boss_hp = 0
 g.begin_finale()
 g.star_storm.age = 3.1 if restart else 1.2
 g.finale_stars = 2
 g.distance = 184.8
 g.collected = 5
 g.score = 13.0
 g.hearts = 1
 g.update_hud()
 g.toggle_pause()
 if restart: g.fresh_button.pressed.emit()
 else: g.menu_button.pressed.emit()
 for i in range(8): await process_frame
 assert(g.running and g.paused and g.level == 5 and g.finale and g.finale_stars == 2 and g.pieces.size() == 5 and g.action.text == "KEEP RUN")
 assert(g.message.text.split("\n")[1] == args[2], g.message.text)
 assert(g.message.text.ends_with("5 of 5 bridge pieces kept."))
 assert(("Ending now skips the Reunion." in g.message.text) == (args[3] == "after"))
 var button: Button = g.fresh_button if restart else g.menu_button
 assert(button.text.begins_with("END STARLIGHT") == (args[3] == "after"))
 print("STATUS ", g.message.text.replace("\n", " | "))
 quit(0 if root.get_viewport().get_texture().get_image().save_png(args[0]) == OK else 1)
