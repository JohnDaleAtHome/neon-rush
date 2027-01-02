extends SceneTree
# C2400dn: where a tap counts as a jump. tap_in_play_area reserves the top band
# (HUD and banner) and the bottom 140px (the pad row). In swipe mode there are no
# pads on screen, so the bottom reserve covers empty screen and a tap there does
# nothing. Sweeps a column of taps and prints which y values jump.
# usage: xvfb-run -s "-screen 0 390x844x24" godot --path . --resolution 390x844 --script res://tools/c2400dn-tap-band.gd -- <w> <h> <buttons:0|1> <x>
var g
var fails := 0

func _init(): call_deferred("run")

func tap(pos: Vector2) -> bool:
	var down := InputEventScreenTouch.new()
	down.index = 0
	down.position = pos
	down.pressed = true
	Input.parse_input_event(down)
	await process_frame
	var up := InputEventScreenTouch.new()
	up.index = 0
	up.position = pos
	up.pressed = false
	Input.parse_input_event(up)
	await process_frame
	var jumped: bool = g.velocity > 0.0
	# Put the runner back on the ground for the next sample.
	g.velocity = 0.0
	g.height = 0.0
	g.jump_buffer = 0.0
	g.touch_active = false
	g.touch_index = -1
	g.touch_moved = false
	g.touch_acted = false
	await process_frame
	return jumped

func run():
	var args := OS.get_cmdline_user_args()
	var w := int(args[0]) if args.size() > 0 else 390
	var h := int(args[1]) if args.size() > 1 else 844
	var buttons := (args[2] == "1") if args.size() > 2 else false
	var x := float(args[3]) if args.size() > 3 else 195.0
	g = load("res://scenes/main.tscn").instantiate()
	root.add_child(g)
	for i in range(6): await process_frame
	g.options.sound = false
	g.options.motion = false
	g.options.buttons = buttons
	g.options.tap = true
	root.size = Vector2i(w, h)
	for i in range(8): await process_frame
	g.mode = "easy"
	g.start_level()
	g.stop_audio()
	for i in range(20): await process_frame
	var canvas: Vector2 = root.get_visible_rect().size
	print("size %dx%d canvas %s buttons %s controls visible %s x %.0f" % [w, h, str(canvas), str(buttons), str(g.controls.visible), x])
	var first_yes := -1.0
	var last_yes := -1.0
	var rows := []
	var y := 8.0
	while y < canvas.y - 4.0:
		var jumped: bool = await tap(Vector2(x, y))
		rows.append("%d:%s" % [int(y), "J" if jumped else "."])
		if jumped:
			if first_yes < 0.0: first_yes = y
			last_yes = y
		y += 24.0
	print("tap column %s" % " ".join(rows))
	print("tap band y %.0f..%.0f (%.0fpx of %.0f)" % [first_yes, last_yes, last_yes - first_yes, canvas.y])
	g.queue_free()
	await process_frame
	quit(0)
