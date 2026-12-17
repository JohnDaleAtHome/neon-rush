extends SceneTree
# Render the Mission clock at two stages of the mochi hunt.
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
 var first := OS.get_cmdline_user_args()[1] == "390x844"
 g.start_level()
 g.stop_audio()
 g.hearts = 3 if first else 1
 g.score = 204 if first else 1284
 g.elapsed = 3.9 if first else 67.9
 g.mission_cores = 1 if first else 5
 g.update_hud()
 g.toggle_pause()
 await process_frame
 await process_frame
 print("PAUSE ", g.message.text.replace("\n", " | "))
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
