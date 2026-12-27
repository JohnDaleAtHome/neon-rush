extends SceneTree
# C2400 follow-up: does the Silver Dunes serpent keep swaying under reduced motion?
# usage: -s tools/c2400b-serpent.gd -- <png> <reduced:0|1>
func _init(): call_deferred("run")
func _ap(n: Node) -> AnimationPlayer:
	if n is AnimationPlayer: return n
	for c in n.get_children():
		var r := _ap(c)
		if r: return r
	return null
func run():
	var args := OS.get_cmdline_user_args()
	var g = load("res://scenes/main.tscn").instantiate()
	root.add_child(g)
	for i in range(8): await process_frame
	g.set_process(false)
	g.options.motion = args[1] == "1"
	var hazard := MeshInstance3D.new()
	hazard.position = Vector3(0, 1.0, -15.0)
	g.add_child(hazard)
	load("res://scripts/visuals/dunes_serpent.gd").build(hazard)
	await process_frame
	var ap := _ap(hazard)
	var p0: float = ap.current_animation_position if ap else -1.0
	var t0 := Time.get_ticks_msec()
	while Time.get_ticks_msec() - t0 < 1500: await process_frame
	var p1: float = ap.current_animation_position if ap else -1.0
	print("C2400b reduced=%s serpent_anim=%.3f->%.3f travel=%.3f speed=%.2f" % [args[1], p0, p1, abs(p1 - p0), ap.speed_scale if ap else -1.0])
	root.get_viewport().get_texture().get_image().save_png(args[0])
	quit(0)
