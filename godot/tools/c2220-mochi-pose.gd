extends SceneTree
# C2220: matched seeded chase frame with Mochi in a chosen animation state.
# usage: -s tools/c2220-mochi-pose.gd -- <png> <Idle|Run|Jump> <frames> [extra_frames]
func _init(): call_deferred("run")
func run():
	var args := OS.get_cmdline_user_args()
	var g = load("res://scenes/main.tscn").instantiate()
	root.add_child(g)
	for i in range(8): await process_frame
	g.set_process(false)
	g.options.sound = false
	g.options.light = false
	g.mode = "chase"
	g.start_level()
	g.stop_audio()
	g.rng.seed = 104729
	for i in range(int(args[2])): g._process(1.0 / 60.0)
	if args.size() > 4 and args[4] == "flip":
		g.bunny.rotation.y = PI
	g.play_animation(args[1], 0.0)
	var extra := int(args[3]) if args.size() > 3 else 0
	if extra > 0:
		g.animator.advance(extra / 60.0)
	# Hold the clip pose and let the ear modifier settle, so the captured ears
	# are the pose the player sees a moment into the state, not the first frame.
	g.animator.speed_scale = 0.0
	var flow = g.find_child("MochiEarFlow", true, false)
	for i in range(12):
		await create_timer(0.03).timeout
		if flow: flow._process_modification()
	for i in range(2): await process_frame
	root.get_viewport().get_texture().get_image().save_png(args[0])
	var head := ""
	if g.bunny:
		var p: Vector3 = g.bunny.global_position
		head = "mochi=(%.2f,%.2f,%.2f)" % [p.x, p.y, p.z]
	print("C2220 anim=%s distance=%.1f %s draws=%d" % [args[1], g.distance, head, Performance.get_monitor(Performance.RENDER_TOTAL_DRAW_CALLS_IN_FRAME)])
	quit(0)
