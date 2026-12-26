extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = true
 g.mode = "mission"
 g.start_level()
 g.set_process(false)
 g.mission_phase = 1
 g.mission_cores = 6
 g.mission_time = g.FROST_CROSSING_SECONDS - 7.0
 g.hearts = 1
 g.score = 1284
 g.elapsed = 67
 g.toggle_pause()
 print("PAUSE: ", g.message.text.replace("\n", " | "))
 for i in range(20): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2077-frost-crossing-%s.png" % OS.get_cmdline_user_args()[0]) == OK)
 quit()
