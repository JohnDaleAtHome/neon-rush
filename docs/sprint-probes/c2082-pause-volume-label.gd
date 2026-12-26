extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = true
 g.options.volume = "full"
 g.mode = "normal"
 g.start_level()
 g.set_process(false)
 g.toggle_sound()
 print("FULL: ", g.sound_button.text)
 g.options.volume = "low"
 g.toggle_sound()
 g.toggle_sound()
 print("LOW: ", g.sound_button.text)
 g.toggle_pause()
 for i in range(10): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2082-pause-volume-%s.png" % OS.get_cmdline_user_args()[0]) == OK)
 quit()
