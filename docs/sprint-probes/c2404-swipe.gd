extends SceneTree
# C2404: how a horizontal swipe of a given length and speed lands, endless modes.
# usage: -s tools/c2404-swipe.gd -- <mode>
func _init(): call_deferred("run")
func touch(g, pressed: bool, index: int, at: Vector2) -> void:
	var e := InputEventScreenTouch.new()
	e.index = index
	e.position = at
	e.pressed = pressed
	g._input(e)
func drag(g, at: Vector2, index: int) -> void:
	var d := InputEventScreenDrag.new()
	d.index = index
	d.position = at
	g._input(d)
func run():
	var args := OS.get_cmdline_user_args()
	var g = load("res://scenes/main.tscn").instantiate()
	root.add_child(g)
	for i in range(8): await process_frame
	g.set_process(false)
	g.options.sound = false
	g.options.light = false
	g.mode = args[0]
	var specs: Array = ["14:1", "17:1", "18:1", "19:1", "20:1", "24:1", "60:10", "46:10"]
	for spec in specs:
		var text: String = str(spec)
		var cut: int = text.find(":")
		var px: float = float(text.substr(0, cut))
		var steps: int = int(text.substr(cut + 1))
		g.start_level()
		g.stop_audio()
		g.running = true
		for i in range(20): g._process(1.0 / 60.0)
		var start := Vector2(160.0, 380.0)
		touch(g, true, 0, start)
		for s in range(1, steps + 1):
			drag(g, start + Vector2(px * float(s) / float(steps), 0.0), 0)
			g._process(1.0 / 60.0)
		touch(g, false, 0, start + Vector2(px, 0.0))
		g._process(1.0 / 60.0)
		print("C2404 mode=%s swipe_setting=%d swipe=%dpx lane=%d moved=%s v=%.1f" % [args[0], int(g.options.swipe), int(px), g.lane, str(g.touch_moved), g.velocity])
	quit(0)
