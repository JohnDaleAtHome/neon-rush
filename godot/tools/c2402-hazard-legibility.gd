extends SceneTree
# C2402: how each hazard reads at gameplay distance in its own world.
# usage: -s tools/c2402-hazard-legibility.gd -- <png> <builder> <world> [z]
func _init(): call_deferred("run")
func run():
	var args := OS.get_cmdline_user_args()
	var g = load("res://scenes/main.tscn").instantiate()
	root.add_child(g)
	for i in range(8): await process_frame
	g.set_process(false)
	g.options.sound = false
	g.options.light = false
	g.mode = "story"
	g.start_level()
	g.stop_audio()
	g.running = true
	for i in range(90): g._process(1.0 / 60.0)
	g.apply_world(int(args[2]))
	for i in range(3): g._process(1.0 / 60.0)
	g.set_process(false)
	var hazard := MeshInstance3D.new()
	var z := -16.0 if args.size() < 4 else float(args[3])
	hazard.position = Vector3(0, 1.0, z)
	g.add_child(hazard)
	load("res://scripts/visuals/%s.gd" % args[1]).build(hazard)
	await process_frame
	await process_frame
	root.get_viewport().get_texture().get_image().save_png(args[0])
	var cam: Camera3D = root.get_viewport().get_camera_3d()
	var at := cam.unproject_position(hazard.global_position)
	print("C2402 builder=%s world=%d z=%.1f screen=(%d,%d) draws=%d" % [args[1], int(args[2]), z, int(at.x), int(at.y), Performance.get_monitor(Performance.RENDER_TOTAL_DRAW_CALLS_IN_FRAME)])
	quit(0)
