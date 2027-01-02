extends SceneTree
# C2400dk: the tablet size (768x1024) has been checked on the menu and the mode
# picker, but not in a run. Renders a chapter with the longest hint and a chase
# run, and measures the banner against the progress line and the pad row against
# the canvas.
# usage: xvfb-run -s "-screen 0 768x1024x24" godot --path . --resolution 768x1024 --script res://tools/c2400dk-tablet.gd -- <story.png> <chase.png>
var g
func _init(): call_deferred("run")
func run():
	var args := OS.get_cmdline_user_args()
	g = load("res://scenes/main.tscn").instantiate()
	root.add_child(g)
	for i in range(6): await process_frame
	g.options.sound = false
	g.options.motion = false
	g.options.buttons = true
	root.size = Vector2i(768, 1024)
	for i in range(6): await process_frame
	var canvas: Vector2 = root.get_visible_rect().size
	print("canvas %s" % canvas)
	# Storm Sea: the longest banner in the game.
	g.mode = "story"; g.level = 3; g.pieces = g.PIECES.slice(0, 3)
	g.start_level(); g.stop_audio()
	for i in range(60): await process_frame
	var gap: float = g.progress_label.position.y - (g.message.position.y + g.banner_text_height())
	print("story banner gap %.1f (message %s)" % [gap, g.message.text.replace("\n", " | ")])
	print("pads rect %s canvas %s inside %s" % [g.controls.get_global_rect(), canvas, str(Rect2(Vector2.ZERO, canvas).encloses(g.controls.get_global_rect()))])
	print("hud rect %s" % g.hud.get_global_rect())
	print("pause rect %s" % g.pause_button.get_global_rect())
	root.get_viewport().get_texture().get_image().save_png(args[0])
	g.running = false
	for i in range(3): await process_frame
	g.mode = "chase"; g.start_level(); g.stop_audio()
	for i in range(40): await process_frame
	print("chase pads %s inside %s" % [g.controls.get_global_rect(), str(Rect2(Vector2.ZERO, canvas).encloses(g.controls.get_global_rect()))])
	root.get_viewport().get_texture().get_image().save_png(args[1])
	g.queue_free(); await process_frame
	quit(0)
