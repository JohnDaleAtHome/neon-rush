extends SceneTree
# Enter actual Mission phases and capture the restart confirmation.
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
 g.mode = "mission"
 g.start_level()
 g.stop_audio()
 g.spawn_time = 99.0
 g.mission_cores = 6
 g._process(1.0 / 60.0)
 assert(g.mission_phase == 1)
 var portrait := OS.get_cmdline_user_args()[1] == "390x844"
 var steps := 420 if portrait else 1081
 for i in range(steps): g._process(1.0 / 60.0)
 assert(g.mission_phase == (1 if portrait else 2) and g.hearts == 3)
 g.toggle_pause()
 g.request_discard("restart")
 await process_frame
 await process_frame
 print("PAUSE ", g.message.text.replace("\n", " | "))
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
