extends SceneTree
# C2400do: the widest desktop a player actually uses. The desktop sweeps so far
# stopped at 1280x800; a maximised 1080p browser is the common case, and the pad
# row and banner both stretch with the width. Renders Storm Sea (longest banner)
# and Chase (widest HUD chip) and measures the stack.
# usage: xvfb-run -s "-screen 0 1920x1080x24" godot --path . --resolution 1920x1080 --script res://tools/c2400do-wide-desktop.gd -- <story.png> <chase.png>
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
	root.size = Vector2i(1920, 1080)
	for i in range(8): await process_frame
	var canvas: Vector2 = root.get_visible_rect().size
	print("canvas %s" % canvas)
	g.mode = "story"; g.level = 3; g.pieces = g.PIECES.slice(0, 3)
	g.start_level(); g.stop_audio()
	for i in range(70): await process_frame
	var chip: Rect2 = g.hud.get_global_rect()
	var banner: Rect2 = g.message.get_global_rect()
	var back: Rect2 = g.status_back.get_global_rect() if is_instance_valid(g.status_back) else Rect2()
	var prog: Rect2 = g.progress_label.get_global_rect()
	var pads: Rect2 = g.controls.get_global_rect()
	var pause: Rect2 = g.pause_button.get_global_rect()
	print("chip %s" % chip)
	print("banner text %s backing %s" % [banner, back])
	print("progress %s pads %s pause %s" % [prog, pads, pause])
	print("banner inside backing %s" % str(back.encloses(banner)))
	print("banner clears progress %s (%.1fpx)" % [str(banner.end.y <= prog.position.y), prog.position.y - banner.end.y])
	print("chip clears banner %s (%.1fpx)" % [str(chip.end.x <= banner.position.x or chip.end.y <= banner.position.y), minf(banner.position.x - chip.end.x, banner.position.y - chip.end.y)])
	print("pads inside canvas %s" % str(Rect2(Vector2.ZERO, canvas).encloses(pads)))
	print("pad row width %.0f of %.0f" % [pads.size.x, canvas.x])
	print("pause clears chip %s" % str(chip.end.x <= pause.position.x))
	print("banner line count %d widest line px %.1f" % [g.message.get_line_count(), g.message.get_theme_font("font").get_string_size(g.message.text.split("\n")[0], HORIZONTAL_ALIGNMENT_LEFT, -1, g.message.get_theme_font_size("font_size")).x])
	root.get_viewport().get_texture().get_image().save_png(args[0])
	g.running = false
	for i in range(3): await process_frame
	g.mode = "chase"; g.start_level(); g.stop_audio()
	for i in range(70): await process_frame
	print("chase chip %s pads %s" % [g.hud.get_global_rect(), g.controls.get_global_rect()])
	root.get_viewport().get_texture().get_image().save_png(args[1])
	g.queue_free(); await process_frame
	quit(0)
