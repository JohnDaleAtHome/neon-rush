extends SceneTree
# C2400ay: can a second thumb use a pad? Godot turns only touch index 0 into the
# mouse press a Button listens for, so a press from any other finger never
# reaches its pad. A player who jumps and switches lanes at the same moment
# loses one of the two inputs. The probe holds the JUMP pad with finger 0, then
# presses the RIGHT pad with finger 1, and reports whether the lane moves.
# It also re-checks that a single finger still moves exactly one lane.
func _init(): call_deferred("run")

func touch(point: Vector2, down: bool, index: int) -> void:
	var e := InputEventScreenTouch.new()
	e.index = index
	e.pressed = down
	e.position = point
	Input.parse_input_event(e)

func run():
	var g = load("res://scenes/main.tscn").instantiate()
	root.add_child(g)
	for i in range(10): await process_frame
	g.options.sound = false
	g.options.motion = false
	g.options.buttons = true
	g.apply_options()
	g.mode = "chase"
	g.start_level()
	g.stop_audio()
	for i in range(30): g._process(1.0 / 60.0)
	for i in range(4): await process_frame
	var jump_pad: Button = g.controls.get_child(1)
	var right_pad: Button = g.controls.get_child(3)
	var jump_point: Vector2 = jump_pad.get_global_rect().get_center()
	var right_point: Vector2 = right_pad.get_global_rect().get_center()
	print("!! pads: JUMP %s  RIGHT %s" % [str(jump_pad.get_global_rect()), str(right_pad.get_global_rect())])
	# Finger 0 holds JUMP.
	touch(jump_point, true, 0)
	for i in range(4): await process_frame
	# Finger 1 presses RIGHT while finger 0 is still down.
	var lane_before: int = g.lane
	touch(right_point, true, 1)
	var frames := -1
	for i in range(10):
		await process_frame
		if frames < 0 and g.lane != lane_before: frames = i + 1
	print("!! second finger on RIGHT while JUMP is held: lane %d -> %d, action on frame %d" % [lane_before, g.lane, frames])
	touch(right_point, false, 1)
	touch(jump_point, false, 0)
	for i in range(8): await process_frame
	# Single finger, one lane, no repeat.
	for i in range(60):
		await process_frame
		if g.height <= 0.01 and g.velocity <= 0.0: break
	g.lane = 1
	await process_frame
	touch(right_point, true, 0)
	for i in range(6): await process_frame
	touch(right_point, false, 0)
	for i in range(6): await process_frame
	print("!! single finger RIGHT from lane 1: lane %d (want 2)" % g.lane)
	print("done")
	quit()
