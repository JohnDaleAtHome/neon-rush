extends SceneTree
# C2400dp: two-finger gesture fuzz. C2400dm let a still finger hand the swipe
# gesture to a second one, so the gesture state machine now has an owner that can
# change mid-gesture. This drives random multi-finger sequences across the modes
# (resting fingers, presses during a live swipe, releases out of order) and checks
# the run invariants plus the ownership ones: the gesture owner is always a finger
# that is actually down, and no gesture survives the last finger lifting.
# usage: godot --headless --path godot --script res://tools/c2400dp-two-finger-fuzz.gd
var g
var violations := 0
var gestures := 0
var down: Array = []

func _init(): call_deferred("run")

func note(what: String) -> void:
	violations += 1
	if violations <= 12: print("VIOLATION %s" % what)

func press(at: Vector2, idx: int) -> void:
	var e := InputEventScreenTouch.new(); e.index = idx; e.position = at; e.pressed = true; g._input(e)
	down.append(idx)
	var pad := pad_at(at)
	if pad != null: pad.button_down.emit()

func drag(at: Vector2, idx: int) -> void:
	var e := InputEventScreenDrag.new(); e.index = idx; e.position = at; g._input(e)

func release(at: Vector2, idx: int) -> void:
	var e := InputEventScreenTouch.new(); e.index = idx; e.position = at; e.pressed = false; g._input(e)
	down.erase(idx)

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
	if g.touch_active and not down.has(g.touch_index): note("%s owner %d not down %s" % [tag, g.touch_index, str(down)])
	if down.is_empty() and g.touch_active: note("%s gesture alive with no finger down" % tag)
	if down.is_empty() and g.touch_index != -1: note("%s stale owner %d" % [tag, g.touch_index])

func run():
	g = load("res://scenes/main.tscn").instantiate()
	root.add_child(g)
	for i in range(6): await process_frame
	g.options.sound = false; g.options.motion = false; g.options.tap = true
	seed(20270102)
	var canvas: Vector2 = root.get_visible_rect().size
	for buttons in [false, true]:
		g.options.buttons = buttons
		for mode in ["easy", "normal", "hard", "chase", "daily", "mission", "story"]:
			g.mode = mode
			if mode == "story": g.level = 2; g.pieces = g.PIECES.slice(0, 2)
			g.start_level(); g.stop_audio()
			down.clear()
			for i in range(4): await process_frame
			var last_score: float = g.score
			for n in range(60):
				# A resting finger: press and keep it for a few gestures.
				if down.is_empty() or (randf() < 0.4 and down.size() < 3):
					press(Vector2(randf_range(0.0, canvas.x), randf_range(0.0, canvas.y)), down.size() if down.is_empty() else int(down.max()) + 1)
				var idx: int = down[int(randi()) % down.size()]
				var start := Vector2(randf_range(0.0, canvas.x), randf_range(0.0, canvas.y))
				var delta := Vector2(randf_range(-90.0, 90.0), randf_range(-90.0, 90.0))
				drag(start, idx)
				drag(start + delta * 0.5, idx)
				drag(start + delta, idx)
				gestures += 1
				await process_frame
				audit("%s%s#%d" % ["btn" if buttons else "swipe", mode, n])
				if g.score < last_score - 0.001: note("%s#%d score fell %.1f -> %.1f" % [mode, n, last_score, g.score])
				last_score = g.score
				# Sometimes lift the resting finger, sometimes lift out of order.
				if randf() < 0.45:
					release(start + delta, idx)
				elif down.size() > 1 and randf() < 0.3:
					release(start, int(down[0]))
				if g.popup_stack.size() > 0:
					for p in g.popup_stack.duplicate():
						if is_instance_valid(p): p.queue_free()
					g.popup_stack.clear()
					if g.paused: g.toggle_pause()
			for idx in down.duplicate(): release(Vector2(canvas.x * 0.5, canvas.y * 0.5), idx)
			down.clear()
			await process_frame
			audit("end %s" % mode)
			g.running = false
			for i in range(2): await process_frame
	print("gestures %d violations %d" % [gestures, violations])
	quit(0 if violations == 0 else 1)
