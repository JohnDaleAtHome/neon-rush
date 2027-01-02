extends SceneTree
# C2400dm: a resting thumb in swipe mode. The gesture owner is the first finger
# down and only its own release or cancel gives it up, so a thumb left resting
# on the screen owns every swipe and the other thumb's swipe does nothing.
# Measured here at 390x844 in swipe mode (options.buttons = false).
# usage: xvfb-run -s "-screen 0 390x844x24" godot --path . --resolution 390x844 --script res://tools/c2400dm-resting-finger.gd
var g
var fails := 0

func _init(): call_deferred("run")

func touch(index: int, pos: Vector2, pressed: bool) -> void:
	var ev := InputEventScreenTouch.new()
	ev.index = index
	ev.position = pos
	ev.pressed = pressed
	Input.parse_input_event(ev)

func drag(index: int, from: Vector2, to: Vector2, steps: int) -> void:
	for i in range(1, steps + 1):
		var ev := InputEventScreenDrag.new()
		ev.index = index
		ev.position = from.lerp(to, float(i) / float(steps))
		ev.relative = (to - from) / float(steps)
		Input.parse_input_event(ev)
		await process_frame

func idle(frames: int) -> void:
	for i in range(frames): await process_frame

func check(label: String, ok: bool, detail: String) -> void:
	print("%s %s (%s)" % ["PASS" if ok else "FAIL", label, detail])
	if not ok: fails += 1

func run():
	g = load("res://scenes/main.tscn").instantiate()
	root.add_child(g)
	await idle(6)
	g.options.sound = false
	g.options.motion = false
	g.options.buttons = false # swipe mode
	g.options.tap = true
	root.size = Vector2i(390, 844)
	await idle(8)
	g.mode = "easy"
	g.start_level()
	g.stop_audio()
	await idle(30)
	print("mode %s buttons %s swipe %d canvas %s" % [g.mode, str(g.options.buttons), int(g.options.swipe), str(root.get_visible_rect().size)])

	# Control: one finger swipes left, one lane.
	g.lane = 1
	g.velocity = 0.0
	await idle(4)
	touch(0, Vector2(300, 450), true)
	await idle(2)
	await drag(0, Vector2(300, 450), Vector2(200, 450), 6)
	touch(0, Vector2(200, 450), false)
	await idle(6)
	check("control: one finger swipes left, one lane", g.lane == 0, "lane %d (want 0)" % g.lane)

	# The case under test: a thumb resting on the screen, then a swipe with the
	# other thumb.
	g.lane = 1
	g.velocity = 0.0
	await idle(4)
	touch(0, Vector2(80, 620), true) # resting thumb, bottom left
	await idle(45) # ~0.75s of rest
	touch(1, Vector2(300, 450), true)
	await idle(2)
	await drag(1, Vector2(300, 450), Vector2(200, 450), 6)
	touch(1, Vector2(200, 450), false)
	await idle(6)
	check("resting thumb: second thumb's swipe still changes lane", g.lane == 0, "lane %d (want 0)" % g.lane)

	# After the resting thumb lifts, the row of gestures must still work.
	touch(0, Vector2(80, 620), false)
	await idle(6)
	g.lane = 1
	g.velocity = 0.0
	await idle(4)
	touch(0, Vector2(200, 450), true)
	await idle(2)
	await drag(0, Vector2(200, 450), Vector2(300, 450), 6)
	touch(0, Vector2(300, 450), false)
	await idle(6)
	check("after the resting thumb lifts, a plain swipe works", g.lane == 2, "lane %d (want 2)" % g.lane)

	# Two fingers landing together must still mean one swipe, not two.
	g.lane = 1
	g.velocity = 0.0
	await idle(4)
	touch(0, Vector2(300, 450), true)
	touch(1, Vector2(300, 500), true)
	await idle(2)
	await drag(0, Vector2(300, 450), Vector2(200, 450), 6)
	await drag(1, Vector2(300, 500), Vector2(200, 500), 6)
	touch(0, Vector2(200, 450), false)
	touch(1, Vector2(200, 500), false)
	await idle(6)
	check("two fingers landing together: one lane change, not two", g.lane == 0, "lane %d (want 0)" % g.lane)

	# A held finger that is still moving owns the gesture: the second finger's
	# press must not steal it mid-swipe.
	g.lane = 1
	g.velocity = 0.0
	await idle(4)
	touch(0, Vector2(300, 450), true)
	await idle(2)
	touch(1, Vector2(120, 600), true)
	await idle(1)
	await drag(0, Vector2(300, 450), Vector2(200, 450), 6)
	await drag(1, Vector2(120, 600), Vector2(120, 700), 4)
	touch(0, Vector2(200, 450), false)
	touch(1, Vector2(120, 700), false)
	await idle(6)
	check("a moving finger keeps the gesture", g.lane == 0, "lane %d (want 0)" % g.lane)

	print("resting finger: %d failure(s)" % fails)
	g.queue_free()
	await process_frame
	quit(0 if fails == 0 else 1)
