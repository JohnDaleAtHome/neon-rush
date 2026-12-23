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
 g.elapsed = 25.0
 g.distance = 184.8
 g.collected = 5
 g.mission_cores = 6
 g.spawn_time = 999.0
 g._process(1.0 / 60.0)
 assert(g.mission_phase == 1)
 g.mission_time = 17.999
 g._process(1.0 / 60.0)
 assert(g.mission_phase == 2 and is_instance_valid(g.boss))
 g.boss_hp = 1
 g.boss_clock = 2.39 if restart else 0.8
 g.score = 1234.0
 g.hearts = 1
 g.update_hud()
 g.toggle_pause()
 if restart: g.fresh_button.pressed.emit()
 else: g.menu_button.pressed.emit()
 for i in range(8): await process_frame
 assert(g.running and g.paused and g.mission_phase == 2 and g.mission_cores == 6 and g.boss_hp == 1 and not g.finale and g.hearts == 1 and g.action.text == "KEEP RUN")
 assert(g.message.text.split("\n")[1] == args[2], g.message.text)
 assert(g.message.text.ends_with("Restart at 0 of 6 mochi." if restart else "Your next Mission starts at 0 of 6 mochi."))
 print("STATUS ", g.message.text.replace("\n", " | "))
 quit(0 if root.get_viewport().get_texture().get_image().save_png(args[0]) == OK else 1)
