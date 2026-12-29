extends SceneTree
func _init(): call_deferred("run")
func run():
	var g = load("res://scenes/main.tscn").instantiate()
	root.add_child(g)
	for i in range(8): await process_frame
	g.options.sound = false
	g.options.motion = false
	g.options.buttons = true
	g.apply_options()
	for level in range(6):
		g.mode = "story"; g.level = level; g.pieces = g.PIECES.slice(0, level)
		g.start_level(); g.stop_audio()
		for i in range(3): g._process(1.0/60.0)
		for i in range(3): await process_frame
		print("!! story level %d (%s) slide_pad=%s" % [level + 1, g.LEVEL_NAMES[level], g.controls.get_child(2).visible])
	for mode in ["easy","normal","hard","chase","daily"]:
		g.mode = mode; g.level = 0; g.pieces = []
		g.start_level(); g.stop_audio()
		for i in range(3): g._process(1.0/60.0)
		for i in range(3): await process_frame
		print("!! %s slide_pad=%s" % [mode, g.controls.get_child(2).visible])
	g.mode = "mission"; g.level = 0; g.pieces = []
	g.start_level(); g.stop_audio()
	for i in range(3): g._process(1.0/60.0)
	for i in range(3): await process_frame
	print("!! mission phase %d slide_pad=%s" % [g.mission_phase, g.controls.get_child(2).visible])
	quit(0)
