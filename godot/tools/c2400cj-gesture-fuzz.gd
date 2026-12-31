extends SceneTree
# C2400cj: random touch gestures across the modes, with the C2400cc ownership rule
# in place. Presses that land on a visible pad also fire its button_down, the way
# the GUI would, so the mix covers pad presses, slides off pads, taps in the play
# area and drags that start anywhere. Invariants after every gesture: lane stays
# 0..2, hearts 0..3, score never drops, distance and clock stay finite, and no more
# than one popup is ever open.
# usage: godot --headless --path godot --script res://tools/c2400cj-gesture-fuzz.gd
var g
var violations := 0
var gestures := 0
func _init(): call_deferred("run")
func note(what: String) -> void:
	violations += 1
	if violations <= 12: print("VIOLATION %s" % what)
func press(at: Vector2, idx := 0) -> void:
	var e := InputEventScreenTouch.new(); e.index = idx; e.position = at; e.pressed = true; g._input(e)
func drag(at: Vector2, idx := 0) -> void:
	var e := InputEventScreenDrag.new(); e.index = idx; e.position = at; g._input(e)
func release(at: Vector2, idx := 0) -> void:
	var e := InputEventScreenTouch.new(); e.index = idx; e.position = at; e.pressed = false; g._input(e)
func pad_at(point: Vector2) -> Button:
	if not is_instance_valid(g.controls) or not g.controls.visible: return null
	for child in g.controls.get_children():
		if child is Button and child.visible and child.get_global_rect().has_point(point): return child
	return null
func audit(tag: String) -> void:
	if g.lane < 0 or g.lane > 2: note("%s lane %d" % [tag, g.lane])
	if g.hearts < 0 or g.hearts > 3: note("%s hearts %d" % [tag, g.hearts])
	if not is_finite(g.distance) or g.distance < 0.0: note("%s distance %s" % [tag, str(g.distance)])
	if not is_finite(g.elapsed): note("%s clock %s" % [tag, str(g.elapsed)])
	if g.popup_stack.size() > 1: note("%s popups %d" % [tag, g.popup_stack.size()])
	if g.running and g.paused and g.controls.visible: note("%s pads visible while paused" % tag)
func run():
	g = load("res://scenes/main.tscn").instantiate()
	root.add_child(g)
	for i in range(6): await process_frame
	g.options.sound = false; g.options.motion = false
	seed(20270101)
	var canvas: Vector2 = root.get_visible_rect().size
	for mode in ["normal", "easy", "hard", "chase", "daily", "mission", "story"]:
		g.mode = mode
		if mode == "story": g.level = 2; g.pieces = g.PIECES.slice(0, 2)
		g.start_level(); g.stop_audio()
		for i in range(4): await process_frame
		var last_score: float = g.score
		for n in range(120):
			var start := Vector2(randf_range(0.0, canvas.x), randf_range(0.0, canvas.y))
			var pad := pad_at(start)
			press(start)
			if pad != null: pad.button_down.emit()
			var delta := Vector2(randf_range(-90.0, 90.0), randf_range(-90.0, 90.0))
			drag(start + delta * 0.5)
			drag(start + delta)
			release(start + delta)
			gestures += 1
			await process_frame
			audit("%s#%d" % [mode, n])
			if g.score < last_score - 0.001: note("%s#%d score fell %.1f -> %.1f" % [mode, n, last_score, g.score])
			last_score = g.score
			if g.popup_stack.size() > 0:
				for p in g.popup_stack.duplicate():
					if is_instance_valid(p): p.queue_free()
				g.popup_stack.clear()
				if g.paused: g.toggle_pause()
		g.running = false
		for i in range(2): await process_frame
	print("gestures %d violations %d" % [gestures, violations])
	quit(0)
