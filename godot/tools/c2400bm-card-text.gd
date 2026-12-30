extends SceneTree
# C2400bm: what a phone reads on the pause card and on a retry card, before and
# after the keyboard half of an input hint is dropped.
# usage: xvfb-run ... -s tools/c2400bm-card-text.gd -- <pause_desktop.png> <pause_touch.png> <retry_desktop.png> <retry_touch.png>
func _init(): call_deferred("run")
func _snap(g, path: String) -> void:
	# probe trap C2383: with _process stopped the card's own fade never runs.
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
	g.touch_hints_override = 0
	g.toggle_pause()
	await _snap(g, args[0])
	g.toggle_pause()
	g.touch_hints_override = 1
	g.toggle_pause()
	await _snap(g, args[1])
	g.touch_hints_override = 0
	g.show_beat("RUN OVER", "A low block ended the run.\nLow block: JUMP or Space as it nears.", "RETRY CLASSIC")
	await _snap(g, args[2])
	g.touch_hints_override = 1
	g.show_beat("RUN OVER", "A low block ended the run.\nLow block: JUMP or Space as it nears.", "RETRY CLASSIC")
	await _snap(g, args[3])
	print("saved 4 shots")
	quit(0)
