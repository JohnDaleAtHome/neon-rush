extends SceneTree
# C2400cc: does a finger that lands on a movement pad and then slides also drive
# the swipe handler? The pads act on button_down (C2400ax); _input arms the swipe
# gesture on every touch press, so one gesture could do two lane changes.
# usage: godot --headless --path godot --script res://tools/c2400cc-pad-drag.gd
var g
func _init(): call_deferred("run")
func press(at: Vector2, index := 0) -> void:
	var e := InputEventScreenTouch.new()
	e.index = index; e.position = at; e.pressed = true
	g._input(e)
func drag(at: Vector2, index := 0) -> void:
	var e := InputEventScreenDrag.new()
	e.index = index; e.position = at
	g._input(e)
func release(at: Vector2, index := 0) -> void:
	var e := InputEventScreenTouch.new()
	e.index = index; e.position = at; e.pressed = false
	g._input(e)
func run():
	g = load("res://scenes/main.tscn").instantiate()
	root.add_child(g)
	for i in range(4): await process_frame
	g.options.sound = false
	g.options.motion = false
	g.options.buttons = true
	g.apply_options()
	g.mode = "chase"
	g.start_level()
	g.stop_audio()
	g.set_physics_process(false)
	for i in range(4): await process_frame
	var right: Button = g.controls.get_child(3)
	var pad_center: Vector2 = right.get_global_rect().get_center()
	print("pad row rect %s  RIGHT pad %s  canvas %s" % [g.controls.get_global_rect(), right.get_global_rect(), root.get_visible_rect().size])
	# A. finger lands on the RIGHT pad, then slides left across the screen
	g.lane = 1
	press(pad_center)
	right.button_down.emit()          # what the GUI does with that press
	print("A after press: lane %d" % g.lane)
	drag(pad_center - Vector2(60, 0))
	release(pad_center - Vector2(60, 0))
	print("A after a 60px slide off the pad: lane %d (1 = the gesture moved two lanes)" % g.lane)
	# B. control: the same slide in the open play area moves one lane
	g.lane = 1
	var open := Vector2(root.get_visible_rect().size.x * 0.5, root.get_visible_rect().size.y * 0.55)
	press(open)
	drag(open - Vector2(60, 0))
	release(open - Vector2(60, 0))
	print("B open-area slide: lane %d (0 = one lane left, as the guide says)" % g.lane)
	# C. a finger on the pad that only taps must not jump
	g.lane = 1; g.height = 0.0; g.velocity = 0.0
	press(pad_center)
	right.button_down.emit()
	release(pad_center)
	print("C pad tap: lane %d height %.2f (no jump expected)" % [g.lane, g.height])
	g.queue_free()
	await process_frame
	quit(0)
