extends SceneTree
# Preview both ways to leave a Classic run after the Gold goal is earned.
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = true
 g.options.light = false
 g.options.buttons = true
 g.mode = "normal"
 g.start_level()
 g.stop_audio()
 g.spawn_time = 99.0
 g.elapsed = 18.0
 g.distance = 251.0
 g.collected = 10
 g._process(1.0 / 60.0)
 assert(g.run_goal and g.gold_unlocked)
 g.toggle_pause()
 g.request_discard("restart" if OS.get_cmdline_user_args()[1] == "390x844" else "menu")
 await process_frame
 await process_frame
 print("PAUSE ", g.message.text.replace("\n", " | "))
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
