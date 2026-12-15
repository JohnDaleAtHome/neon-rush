extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.rng.seed = 104729
 g.mode = "mission"
 g.options.sound = false
 g.options.buttons = true
 g.options.motion_system = false
 g.options.motion = true
 g.start_level()
 g.spawn_time = 999.0
 g.mission_cores = 6
 g._process(0.016)
 for t in range(125): g._process(1.0/60.0)
 g.mission_time = 18.0
 g._process(0.016)
 for t in range(585): g._process(1.0/60.0)
 if g.mission_phase != 2 or g.eclipse_ring_event != "telegraph" or g.last_open: quit(1); return
 print("MISSION RING WARN: frame=",g.elapsed," age=",g.eclipse_rings.telegraph_age," hearts=",g.hearts," | ", g.progress_label.text, " | ", g.status_label.text)
 await process_frame
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
