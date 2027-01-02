extends SceneTree
# C2400dm: two thumbs at once. The pads are plain Buttons driven by button_down
# (C2400ax), and the game's own swipe handler deliberately ignores a second
# finger ("the first held finger owns the gesture"). Nothing in the suite ever
# pressed two pads in the same frame, so this probe measures whether both
# actions land, and whether the pad row still answers after a two-finger
# sequence.
# usage: xvfb-run -s "-screen 0 390x844x24" godot --path . --resolution 390x844 --script res://tools/c2400dm-multitouch.gd
var g
var pads := {}
var btns := {}
var fails := 0

func _init(): call_deferred("run")

func press(pad: String, index: int) -> void:
	var ev := InputEventScreenTouch.new()
	ev.index = index
	ev.position = pads[pad]
	ev.pressed = true
	Input.parse_input_event(ev)

func release(pad: String, index: int) -> void:
	var ev := InputEventScreenTouch.new()
	ev.index = index
	ev.position = pads[pad]
	ev.pressed = false
	Input.parse_input_event(ev)

func idle(frames: int) -> void:
	for i in range(frames): await process_frame

func states() -> String:
	var out := []
	for k in btns.keys():
		if is_instance_valid(btns[k]):
			out.append("%s vis=%s pressed=%s" % [k, str(btns[k].visible), str(btns[k].button_pressed)])
	return ", ".join(out)

func check(label: String, ok: bool, detail: String) -> void:
	print("%s %s (%s)" % ["PASS" if ok else "FAIL", label, detail])
	if not ok: fails += 1

func run():
	g = load("res://scenes/main.tscn").instantiate()
	root.add_child(g)
	await idle(6)
	g.options.sound = false
	g.options.motion = false
	g.options.buttons = true
	root.size = Vector2i(390, 844)
	await idle(8)
	# Story mode: the only mode with all four pads on screen.
	g.mode = "story"; g.level = 2; g.pieces = g.PIECES.slice(0, 0)
	g.start_level()
	g.stop_audio()
	await idle(40)
	for child in g.controls.get_children():
		if child is Button and child.visible:
			btns[child.text] = child
			pads[child.text] = child.get_global_rect().get_center()
	print("visible pads %s" % str(pads))
	if pads.size() < 4:
		print("FAIL expected four visible pads in story mode")
		g.queue_free(); await process_frame; quit(1); return

	# 0. Control: one finger, one pad.
	g.lane = 1
	await idle(4)
	press("LEFT", 0)
	await idle(3)
	release("LEFT", 0)
	await idle(3)
	check("control single touch: lane moved left", g.lane == 0, "lane %d (want 0)" % g.lane)
	await idle(10)

	# 1. Both thumbs land in the same frame.
	g.lane = 1
	await idle(4)
	press("RIGHT", 0)
	press("JUMP", 1)
	await idle(3)
	check("same-frame RIGHT+JUMP: lane moved right", g.lane == 2, "lane %d (want 2)" % g.lane)
	check("same-frame RIGHT+JUMP: jump started", g.velocity > 0.0 or g.height > 0.0, "velocity %.2f height %.2f" % [g.velocity, g.height])
	release("RIGHT", 0)
	release("JUMP", 1)
	await idle(10)
	print("after same-frame pair: %s" % states())

	# 2. One finger held down, the other taps another pad.
	g.lane = 1
	g.velocity = 0.0
	await idle(4)
	press("LEFT", 0)
	await idle(6)
	press("JUMP", 1)
	await idle(3)
	check("held LEFT then tap JUMP: lane moved left", g.lane == 0, "lane %d (want 0)" % g.lane)
	check("held LEFT then tap JUMP: jump started", g.velocity > 0.0 or g.height > 0.0, "velocity %.2f height %.2f" % [g.velocity, g.height])
	release("LEFT", 0)
	release("JUMP", 1)
	await idle(60)
	print("after held+tap pair: %s" % states())

	# 3. After that sequence the pad row must still answer a plain tap.
	g.lane = 1
	g.velocity = 0.0
	await idle(4)
	press("RIGHT", 0)
	await idle(3)
	release("RIGHT", 0)
	await idle(3)
	check("plain tap after two-finger play: lane moved right", g.lane == 2, "lane %d (want 2)" % g.lane)
	await idle(10)
	g.lane = 1
	g.velocity = 0.0
	await idle(4)
	press("SLIDE", 0)
	await idle(3)
	release("SLIDE", 0)
	await idle(3)
	check("plain slide tap after two-finger play: slide started", g.slide_time > 0.0, "slide_time %.2f" % g.slide_time)
	await idle(60)
	print("final states: %s" % states())

	print("multitouch: %d failure(s)" % fails)
	g.queue_free()
	await process_frame
	quit(0 if fails == 0 else 1)
