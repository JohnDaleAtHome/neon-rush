extends SceneTree
# C2400ax: when does a control pad answer - on the thumb landing, or on the lift?
# Keyboard (MOVEMENT_KEYS in _input) and gamepad (PAD_ACTIONS) both act on the
# press frame. The pads are Buttons, so this measures how many frames pass
# between the press and the action while the pad is still held, for a mouse
# press and for a real touch, and checks the release does not repeat the action.
# Before the fix: action on frame -1 while held (nothing happens until release).
# After: action on frame 1, release adds nothing.
func _init(): call_deferred("run")

func mouse(point: Vector2, down: bool) -> void:
	var e := InputEventMouseButton.new()
	e.button_index = MOUSE_BUTTON_LEFT
	e.pressed = down
	e.position = point
	e.global_position = point
	Input.parse_input_event(e)

func touch(point: Vector2, down: bool) -> void:
	var e := InputEventScreenTouch.new()
	e.index = 0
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
	# Let the control strip lay itself out before reading pad rects.
	for i in range(4): await process_frame
	var lane_pad: Button = g.controls.get_child(3)
	var jump_pad: Button = g.controls.get_child(1)
	print("!! pads: RIGHT %s  JUMP %s" % [str(lane_pad.get_global_rect()), str(jump_pad.get_global_rect())])
	var lane_point: Vector2 = lane_pad.get_global_rect().get_center()
	var jump_point: Vector2 = jump_pad.get_global_rect().get_center()

	# 1. Mouse press on RIGHT, held: how many frames until the lane moves?
	var start_lane: int = g.lane
	mouse(lane_point, true)
	var frames := -1
	for i in range(10):
		await process_frame
		if frames < 0 and g.lane != start_lane: frames = i + 1
	print("!! mouse RIGHT held: lane %d -> %d, action on frame %d" % [start_lane, g.lane, frames])
	var held_lane: int = g.lane
	mouse(lane_point, false)
	for i in range(8): await process_frame
	print("!! mouse RIGHT released: lane %d, extra move after release: %s" % [g.lane, str(g.lane != held_lane)])

	# 2. Real touch press on the JUMP pad, held: does the jump start at once?
	for i in range(90):
		await process_frame
		if g.height <= 0.01 and g.velocity <= 0.0: break
	var vel_before: float = g.velocity
	touch(jump_point, true)
	var touch_frames := -1
	var peak: float = g.height
	for i in range(10):
		await process_frame
		peak = maxf(peak, g.height)
		if touch_frames < 0 and (g.velocity > vel_before + 0.5 or g.height > 0.02): touch_frames = i + 1
	print("!! touch JUMP held: action on frame %d, peak height %.2f while held (a jump peaks and lands inside 8 frames)" % [touch_frames, peak])
	touch(jump_point, false)
	for i in range(6): await process_frame
	print("!! touch JUMP released: velocity %.2f (one jump only: %s)" % [g.velocity, str(g.velocity < 8.5)])

	# 3. A touch lane change must move exactly one lane, not two.
	for i in range(90):
		await process_frame
		if g.height <= 0.01 and g.velocity <= 0.0: break
	g.lane = 1
	await process_frame
	touch(lane_point, true)
	for i in range(6): await process_frame
	touch(lane_point, false)
	for i in range(6): await process_frame
	print("!! touch RIGHT press+release from lane 1: lane %d (want 2)" % g.lane)
	print("done")
	quit()
