extends SceneTree
# C2400bp: the eclipse-ring status strip on a phone, driven through a real mission
# run rather than a forced phase, so the strip's own wording is the shipped one.
# usage: xvfb-run ... -s tools/c2400bp-strip.gd -- <strip_d.png> <strip_t.png>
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
	g.hearts = 99
	g.mission_cores = 6
	var frames := 0
	while g.mission_phase != 2 and frames < 4000:
		g._process(1.0 / 60.0)
		frames += 1
	print("phase 2 after %d frames, hearts %d" % [frames, g.hearts])
	# The fight opens the shield on a cycle; wait for the eclipse ring's telegraph.
	frames = 0
	while g.eclipse_ring_event != "telegraph" and frames < 6000:
		g._process(1.0 / 60.0)
		frames += 1
	print("telegraph after %d more frames, event=%s" % [frames, g.eclipse_ring_event])
	g.touch_hints_override = 0
	g._process(1.0 / 60.0)
	print("STRIP DESKTOP: %s" % g.progress_label.text)
	await _snap(g, args[0])
	g.touch_hints_override = 1
	g._process(1.0 / 60.0)
	print("STRIP TOUCH: %s" % g.progress_label.text)
	await _snap(g, args[1])
	quit(0)
