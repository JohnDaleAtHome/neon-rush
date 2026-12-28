extends SceneTree
# C2402: how many pixels a hazard actually occupies at a given distance, by
# rendering the same frame with the hazard and without it.
# usage: -s tools/c2402-hazard-footprint.gd -- <pngOn> <pngOff> <builder> <world> <z>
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
	g.apply_world(int(args[3]))
	for i in range(30): g._process(1.0 / 60.0)
	g.set_process(false)
	var hazard := MeshInstance3D.new()
	hazard.position = Vector3(0, 1.0, float(args[4]))
	g.add_child(hazard)
	load("res://scripts/visuals/%s.gd" % args[2]).build(hazard)
	await process_frame
	await process_frame
	root.get_viewport().get_texture().get_image().save_png(args[0])
	hazard.visible = false
	await process_frame
	await process_frame
	root.get_viewport().get_texture().get_image().save_png(args[1])
	print("C2402 footprint builder=%s world=%s z=%s" % [args[2], args[3], args[4]])
	quit(0)
