extends SceneTree
# C2402: with reduced motion on, what still moves in a normal frame?
# usage: -s tools/c2402-motion-residual.gd -- <pngA> <pngB> <world>
func _init(): call_deferred("run")
func _skel(n: Node) -> Skeleton3D:
	if n is Skeleton3D: return n
	for c in n.get_children():
		var r := _skel(c)
		if r: return r
	return null
func run():
	var args := OS.get_cmdline_user_args()
	var g = load("res://scenes/main.tscn").instantiate()
	root.add_child(g)
	for i in range(8): await process_frame
	g.set_process(false)
	g.options.sound = false
	g.options.motion = true
	g.options.light = false
	g.mode = "story"
	g.start_level()
	g.stop_audio()
	g.running = true
	for i in range(120): g._process(1.0 / 60.0)
	g.apply_world(int(args[2]))
	for i in range(60): g._process(1.0 / 60.0)
	g.set_process(false)
	await process_frame
	var skel := _skel(g.player)
	var idx: int = skel.find_bone("Ear3.L") if skel else -1
	var ear_a: float = skel.get_bone_global_pose(idx).basis.y.z if skel else -9.0
	root.get_viewport().get_texture().get_image().save_png(args[0])
	var t0 := Time.get_ticks_msec()
	while Time.get_ticks_msec() - t0 < 500: await process_frame
	root.get_viewport().get_texture().get_image().save_png(args[1])
	var ear_b: float = skel.get_bone_global_pose(idx).basis.y.z if skel else -9.0
	print("C2402 residual world=%d reduced=%s ear=%.4f->%.4f drift=%.4f speed=%.2f" % [int(args[2]), str(g.options.motion), ear_a, ear_b, abs(ear_b - ear_a), g.animator.speed_scale])
	quit(0)
