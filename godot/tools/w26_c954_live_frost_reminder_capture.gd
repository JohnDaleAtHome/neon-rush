extends SceneTree
# Compare live Frost Moon guidance after its entry banner ends.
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
 g.mode = "mission"
 g.start_level()
 g.mission_cores = 6
 g.spawn_time = 100.0
 g._process(1.0 / 60.0)
 var frames := 360 if OS.get_cmdline_user_args()[1] == "390x844" else 600
 for i in range(frames): g._process(1.0 / 60.0)
 assert(g.mission_phase == 1 and g.banner_time <= 0.0 and g.running)
 for i in range(3): await process_frame
 print("FROST ", g.message.text.replace("\n", " | "), " | ", g.progress_label.text)
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
