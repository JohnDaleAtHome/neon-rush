extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = true
 g.mode = "normal"
 g.start_level()
 g.set_process(false)
 g.shield = true
 g.score = 820
 g.distance = 140.0
 g.collected = 5
 g.elapsed = 26
 g.toggle_pause()
 print("PAUSE: ", g.message.text.replace("\n", " | "))
 for i in range(10): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2085-pause-shield-%s.png" % OS.get_cmdline_user_args()[0]) == OK)
 quit()
