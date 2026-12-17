extends SceneTree
# Capture the live Mission intro with its controls and objective meter.
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.light = false
 g.options.motion_system = false
 g.options.motion = true
 g.options.banners = true
 g.mode = "mission"
 g.start_level()
 for i in range(90): g._process(1.0 / 60.0)
 assert(g.mission_phase == 0 and g.banner_time > 0.0 and g.running)
 for i in range(3): await process_frame
 print("OPENING ", g.message.text.replace("\n", " | "), " | ", g.progress_label.text)
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
