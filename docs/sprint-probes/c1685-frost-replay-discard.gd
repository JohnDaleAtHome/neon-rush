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
 g.mode = "mission"
 g.start_level()
 for i in range(8): await process_frame
 g.set_process(false)
 g.elapsed = 17.0 if restart else 14.0
 g.mission_phase = 1
 g.mission_cores = 6
 g.mission_time = 2.8 if restart else 11.0
 g.distance = 184.8
 g.collected = 5
 g.score = 13.0
 g.hearts = 1
 g.update_hud()
 g.toggle_pause()
 if restart: g.fresh_button.pressed.emit()
 else: g.menu_button.pressed.emit()
 for i in range(8): await process_frame
 assert(g.running and g.paused and g.mission_phase == 1 and g.mission_cores == 6 and g.hearts == 1 and g.action.text == "KEEP RUN")
 assert(g.message.text.split("\n")[1] == args[2], g.message.text)
 var old := "Restart the Mission?" if restart else "Return to the main menu?"
 var fresh := "Restart Mission from the mochi hunt?" if restart else "Exit Frost Crossing to the menu?"
 var old_reset := "Restart at 0 of 6 mochi." if restart else "Your next Mission starts at 0 of 6 mochi."
 var fresh_reset := "Gather all 6 mochi again." if restart else "Next Mission: gather all 6 mochi again."
 assert(g.message.text.begins_with(old if args[3] == "before" else fresh), g.message.text)
 assert(g.message.text.ends_with(old_reset if args[3] == "before" else fresh_reset), g.message.text)
 print("STATUS ", g.message.text.replace("\n", " | "))
 quit(0 if root.get_viewport().get_texture().get_image().save_png(args[0]) == OK else 1)
