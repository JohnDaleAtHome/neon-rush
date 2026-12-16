extends SceneTree
# Render the Mission guardian-wake message.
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
 g.mission_phase = 1
 g.mission_time = 18.0
 g._process(0.016)
 g.set_process(false)
 await process_frame
 await process_frame
 print("WAKE phase=", g.mission_phase, " ", g.message.text.replace("\n", " | "), " banner=", g.banner_time)
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
