extends SceneTree
# C2400: does reduced motion still the chapter decoration that animates itself?
# usage: -s tools/c2400-motion-decor.gd -- <pngA> <pngB> <reduced:0|1>
func _init(): call_deferred("run")
func _mat(c: Color) -> StandardMaterial3D:
	var m := StandardMaterial3D.new()
	m.emission_enabled = true
	m.emission = c
	m.emission_energy_multiplier = 2.2
	m.albedo_color = c
	return m
func _blob(parent: Node3D, at: Vector3, c: Color) -> void:
	var mi := MeshInstance3D.new()
	var sp := SphereMesh.new()
	sp.radius = 0.16
	sp.height = 0.32
	mi.mesh = sp
	mi.position = at
	mi.material_override = _mat(c)
	parent.add_child(mi)
func run():
	var args := OS.get_cmdline_user_args()
	var g = load("res://scenes/main.tscn").instantiate()
	root.add_child(g)
	for i in range(8): await process_frame
	g.set_process(false)
	g.options.sound = false
	g.options.motion = args[2] == "1"
	g.options.light = false
	g.mode = "story"
	g.start_level()
	g.stop_audio()
	g.running = true
	for i in range(120): g._process(1.0 / 60.0)
	g.set_process(false)
	# A lightning gate with its arc flicker, a grove pod with its swing, and a
	# whirlpool with its ring spin, all in front of the running camera.
	var gate := Node3D.new()
	gate.position = Vector3(-1.6, 1.3, -17.0)
	g.add_child(gate)
	var arc: Node3D = load("res://scripts/visuals/sea_arc_flicker.gd").new()
	gate.add_child(arc)
	for s in range(3):
		_blob(arc, Vector3(-0.45 + 0.45 * s, 0.1 * s, 0), Color("7fe8ff"))
	var pod: MeshInstance3D = load("res://scripts/visuals/grove_pod_swing.gd").new()
	var pod_mesh := SphereMesh.new()
	pod_mesh.radius = 0.3
	pod_mesh.height = 0.6
	pod.mesh = pod_mesh
	pod.material_override = _mat(Color("9fe08a"))
	pod.position = Vector3(1.7, 1.2, -16.0)
	g.add_child(pod)
	var pool := Node3D.new()
	pool.position = Vector3(0.0, 0.35, -14.0)
	g.add_child(pool)
	var ring: Node3D = load("res://scripts/visuals/sea_ring_spin.gd").new()
	pool.add_child(ring)
	for s in range(2):
		_blob(ring, Vector3(0.55 * s, 0, 0), Color("bfe9ff"))
	await process_frame
	await process_frame
	root.get_viewport().get_texture().get_image().save_png(args[0])
	# Sample two seconds of wall clock: how often the arc blinks off, how far
	# the pod swings and how far the whirlpool rings turn.
	var off_frames := 0
	var samples := 0
	var pod_lo := 999.0
	var pod_hi := -999.0
	var ring_start := ring.rotation.y
	var t0 := Time.get_ticks_msec()
	while Time.get_ticks_msec() - t0 < 2000:
		await process_frame
		samples += 1
		if not arc.visible: off_frames += 1
		pod_lo = minf(pod_lo, pod.rotation.z)
		pod_hi = maxf(pod_hi, pod.rotation.z)
	print("C2400 sample frames=%d arc_off=%d pod_swing=%.4f ring_turn=%.4f" % [samples, off_frames, pod_hi - pod_lo, abs(ring.rotation.y - ring_start)])
	root.get_viewport().get_texture().get_image().save_png(args[1])
	var cam: Camera3D = root.get_viewport().get_camera_3d()
	var at_arc := cam.unproject_position(arc.global_position)
	var at_pod := cam.unproject_position(pod.global_position)
	var at_ring := cam.unproject_position(ring.global_position)
	print("C2400 reduced=%s arc_visible=%s pod_rot_z=%.4f ring_rot_y=%.4f screen arc=(%d,%d) pod=(%d,%d) ring=(%d,%d)" % [str(g.options.motion), str(arc.visible), pod.rotation.z, ring.rotation.y, int(at_arc.x), int(at_arc.y), int(at_pod.x), int(at_pod.y), int(at_ring.x), int(at_ring.y)])
	quit(0)
