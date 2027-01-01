extends SceneTree
# C2400db: the guide says "The SLIDE pad appears only where arches can arrive:
# Cinnamon Grove, Storm Sea, Shadow Comet, Chase and the Mission frost crossing."
# This walks every mode and chapter and asserts exactly that - a pad that shows up
# where nothing can be slid under is dead screen space, and one that is missing
# where arches come is worse.
var g
var bad := 0
func check(ok: bool, what: String) -> void:
	if not ok:
		bad += 1
		print("FAIL %s" % what)
func slide_visible() -> bool:
	return g.controls.visible and g.controls.get_child(2).visible
func _init(): call_deferred("run")
func run():
	g = load("res://scenes/main.tscn").instantiate()
	root.add_child(g)
	await process_frame
	g.set_process(false)
	g.options.sound = false
	g.options.buttons = true
	# Story chapters: arches arrive in Cinnamon Grove (2), Storm Sea (3) and
	# Shadow Comet (4) only.
	for level in range(6):
		g.mode = "story"; g.level = level; g.pieces = g.PIECES.slice(0, level)
		g.start_level(); g.stop_audio()
		for i in range(3): await process_frame
		var want: bool = level in [2, 3, 4]
		check(slide_visible() == want, "story level %d: SLIDE visible %s, expected %s" % [level, str(slide_visible()), str(want)])
		g.running = false
		for i in range(2): await process_frame
	# Chase has arches.
	g.mode = "chase"; g.start_level(); g.stop_audio()
	for i in range(3): await process_frame
	check(slide_visible(), "chase: SLIDE is offered")
	g.running = false
	for i in range(2): await process_frame
	# The endless modes, Daily and the Meadow have none.
	for mode in ["normal", "easy", "hard", "daily"]:
		g.mode = mode; g.start_level(); g.stop_audio()
		for i in range(3): await process_frame
		check(not slide_visible(), "%s: no SLIDE pad, got %s" % [mode, str(slide_visible())])
		g.running = false
		for i in range(2): await process_frame
	# Mission: the mochi phase has no arches, the Frost Crossing does.
	g.mode = "mission"; g.mission_phase = 0; g.start_level(); g.stop_audio()
	for i in range(3): await process_frame
	check(not slide_visible(), "mission mochi phase: no SLIDE pad")
	g.mission_phase = 1; g.refresh_touch_controls()
	for i in range(2): await process_frame
	check(slide_visible(), "mission frost crossing: SLIDE is offered")
	g.running = false
	for i in range(2): await process_frame
	# With movement buttons off there is no pad row at all.
	g.options.buttons = false
	g.mode = "chase"; g.start_level(); g.stop_audio()
	for i in range(3): await process_frame
	check(not slide_visible(), "swipe mode: no SLIDE pad even where arches arrive")
	if bad == 0:
		print("PASS the SLIDE pad appears exactly where arches can arrive")
	g.queue_free(); await process_frame
	quit(1 if bad > 0 else 0)
