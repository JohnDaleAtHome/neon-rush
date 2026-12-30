extends SceneTree
# C2400bn: the frost crossing banner on a phone, before and after the keyboard
# half of an input hint is dropped.
# usage: xvfb-run ... -s tools/c2400bn-live-cues.gd -- <banner_d> <banner_t>
func _init(): call_deferred("run")
func _snap(g, path: String) -> void:
	g.panel.modulate.a = 1.0
	g.message.modulate.a = 1.0
	await process_frame
	await process_frame
	root.get_viewport().get_texture().get_image().save_png(path)
func run():
	var args := OS.get_cmdline_user_args()
	var g = load("res://scenes/main.tscn").instantiate()
	root.add_child(g)
	for i in range(8): await process_frame
	g.set_process(false)
	g.options.sound = false
	g.options.buttons = true
	g.mode = "mission"
	g.start_level()
	g.stop_audio()
	g.mission_cores = 6
	g.mission_phase = 2
	g.elapsed = 60.0
	g.boss_clock = 0.0
	g.banner_time = 0.0
	g.running = true
	g.eclipse_ring_event = "telegraph"
	g._process(1.0 / 60.0)
	print("STRIP D: %s" % g.progress_label.text)
	g.touch_hints_override = 1
	g.eclipse_ring_event = "telegraph"
	g._process(1.0 / 60.0)
	print("STRIP T: %s" % g.progress_label.text)
	g.touch_hints_override = 0
	g.mission_phase = 1
	g.banner_time = 2.0
	g.running = true
	g.touch_hints_override = 0
	g.message.text = g.mission_frost_controls()
	print("BANNER DESKTOP: %s" % g.message.text.replace("\n", " | "))
	await _snap(g, args[0])
	g.touch_hints_override = 1
	g.message.text = g.mission_frost_controls()
	print("BANNER TOUCH: %s" % g.message.text.replace("\n", " | "))
	await _snap(g, args[1])
	print("done")
	quit(0)
