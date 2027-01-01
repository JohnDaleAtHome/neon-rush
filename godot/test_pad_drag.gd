extends SceneTree
# C2400cc regression: a finger that lands on a movement pad and then slides must
# not drive the swipe handler as well. The pads act on button_down (C2400ax) and
# the swipe gesture arms on every touch press, so one press-and-slide used to
# move two lanes. Checked at three sizes and every pad placement, with a control
# that a slide just above the pads and a slide in swipe mode still change one lane.
var g
var bad := 0
func check(ok: bool, what: String) -> void:
	if not ok:
		bad += 1
		print("FAIL %s" % what)
func press(at: Vector2) -> void:
	var e := InputEventScreenTouch.new(); e.index = 0; e.position = at; e.pressed = true; g._input(e)
func drag(at: Vector2) -> void:
	var e := InputEventScreenDrag.new(); e.index = 0; e.position = at; g._input(e)
func release(at: Vector2) -> void:
	var e := InputEventScreenTouch.new(); e.index = 0; e.position = at; e.pressed = false; g._input(e)
func _init(): call_deferred("run")
func run():
	g = load("res://scenes/main.tscn").instantiate(); root.add_child(g); await process_frame
	g.options.sound = false; g.options.motion = false
	g.mode = "chase"; g.start_level(); g.stop_audio(); g.set_physics_process(false)
	for dim in [Vector2i(390, 844), Vector2i(320, 568), Vector2i(844, 390)]:
		root.size = dim
		for hand in ["center", "left", "right"]:
			for large in [false, true]:
				g.options.buttons = true; g.options.hand = hand; g.options.large = large
				g.apply_options(); g.adapt_layout()
				for i in range(4): await process_frame
				var where := "%s hand=%s large=%s" % [dim, hand, large]
				var left: Button = g.controls.get_child(0)
				var right: Button = g.controls.get_child(3)
				# 1. Press on a pad, then slide the same finger far enough to swipe.
				g.lane = 1
				press(right.get_global_rect().get_center()); right.button_down.emit()
				drag(right.get_global_rect().get_center() - Vector2(60, 0))
				release(right.get_global_rect().get_center() - Vector2(60, 0))
				check(g.lane == 2, "pad press plus slide moves one lane, not two (%s): lane %d" % [where, g.lane])
				# 2. The same slide starting just above the pads is still a swipe.
				g.lane = 1
				var above := Vector2(left.get_global_rect().get_center().x, left.get_global_rect().position.y - 8.0)
				press(above); drag(above - Vector2(60, 0)); release(above - Vector2(60, 0))
				check(g.lane == 0, "a slide above the pad row still changes one lane (%s): lane %d" % [where, g.lane])
				# 3. A press on Pause is not a swipe either.
				g.lane = 1
				if g.pause_button.visible:
					press(g.pause_button.get_global_rect().get_center())
					drag(g.pause_button.get_global_rect().get_center() - Vector2(60, 0))
					release(g.pause_button.get_global_rect().get_center() - Vector2(60, 0))
					check(g.lane == 1, "a slide off Pause leaves the lane alone (%s): lane %d" % [where, g.lane])
	# 3b. The guide's own promise: one long drag can move you two lanes, and a
	# single drag that is released moves one.
	root.size = Vector2i(390, 844)
	g.options.buttons = true; g.options.hand = "center"; g.options.large = false
	g.apply_options(); g.adapt_layout()
	for i in range(4): await process_frame
	var play := Vector2(195.0, 500.0)
	g.lane = 0
	press(play); drag(play + Vector2(60, 0)); drag(play + Vector2(120, 0)); release(play + Vector2(120, 0))
	check(g.lane == 2, "one long drag moves two lanes, got lane %d" % g.lane)
	g.lane = 0
	press(play); drag(play + Vector2(60, 0)); release(play + Vector2(60, 0))
	check(g.lane == 1, "a drag released after one threshold moves one lane, got lane %d" % g.lane)
	# 3c. Tap to jump off: a tap in the play area does nothing, a swipe up still jumps.
	g.options.tap = false
	g.height = 0.0; g.velocity = 0.0
	press(play); release(play)
	check(g.height == 0.0 and g.velocity <= 0.0, "with Tap to jump off a play-area tap does not jump")
	g.height = 0.0; g.velocity = 0.0
	press(play); drag(play - Vector2(0, 70)); release(play - Vector2(0, 70))
	check(g.velocity > 0.0, "with Tap to jump off a swipe up still jumps")
	g.options.tap = true
	# 3d. "Taller touch buttons" gets taller, not wider (the Settings note says so).
	g.options.buttons = true; g.options.hand = "center"; g.options.large = false
	g.apply_options(); g.adapt_layout()
	for i in range(4): await process_frame
	var short_rect: Rect2 = g.controls.get_child(0).get_global_rect()
	g.options.large = true; g.apply_options(); g.adapt_layout()
	for i in range(4): await process_frame
	var tall_rect: Rect2 = g.controls.get_child(0).get_global_rect()
	check(tall_rect.size.y > short_rect.size.y, "taller buttons are taller: %.0f -> %.0f" % [short_rect.size.y, tall_rect.size.y])
	check(absf(tall_rect.size.x - short_rect.size.x) <= 1.0, "taller buttons are not wider: %.0f -> %.0f" % [short_rect.size.x, tall_rect.size.x])
	g.options.large = false; g.apply_options(); g.adapt_layout()
	for i in range(3): await process_frame
	# 4. In swipe mode the pads are hidden, so the bottom band stays a swipe surface.
	for dim in [Vector2i(390, 844), Vector2i(320, 568)]:
		root.size = dim
		g.options.buttons = false; g.apply_options(); g.adapt_layout()
		for i in range(4): await process_frame
		g.lane = 1
		var band := Vector2(float(dim.x) * 0.5, float(dim.y) - 40.0)
		press(band); drag(band - Vector2(60, 0)); release(band - Vector2(60, 0))
		check(g.lane == 0, "swipe mode still swipes from the bottom band (%s): lane %d" % [dim, g.lane])
	if bad == 0:
		print("PASS a pad press owns its finger: press-and-slide moves one lane, slides above the pads and in swipe mode still swipe")
	g.queue_free(); await process_frame
	quit(1 if bad > 0 else 0)
