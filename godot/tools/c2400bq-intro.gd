extends SceneTree
# C2400bq: the guardian fight's opening line on a phone, before and after the
# arrow-key half is dropped.
# usage: xvfb-run ... -s tools/c2400bq-intro.gd -- <intro_d.png> <intro_t.png>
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
	g.banner_time = 4.0
	g.running = true
	g.touch_hints_override = 0
	g.message.text = g.mission_guardian_intro()
	print("INTRO DESKTOP: %s" % g.message.text.replace("\n", " | "))
	await _snap(g, args[0])
	g.touch_hints_override = 1
	g.message.text = g.mission_guardian_intro()
	print("INTRO TOUCH: %s" % g.message.text.replace("\n", " | "))
	await _snap(g, args[1])
	quit(0)
