extends SceneTree
# Desktop wording dump: every banner and card a keyboard player sees, printed in a
# fixed order so two trees can be diffed line for line. touch_hints_override = 0
# forces the no-touchscreen path on a headless box.
var g
func _init(): call_deferred("run")
func line(tag: String, text: String) -> void:
	print("D %s|%s" % [tag, text.replace("\n", " / ")])
func run():
	g = load("res://scenes/main.tscn").instantiate()
	root.add_child(g)
	for i in range(6): await process_frame
	g.set_process(false)
	if g.get("touch_hints_override") != null: g.touch_hints_override = 0
	g.options.sound = false
	g.options.motion = false
	g.options.buttons = true
	for setup in [["story", 2], ["story", 3], ["story", 4], ["mission", 0], ["chase", 0], ["daily", 0], ["normal", 0]]:
		g.mode = setup[0]
		if setup[0] == "story": g.level = setup[1]; g.pieces = g.PIECES.slice(0, setup[1])
		g.start_level(); g.stop_audio()
		for i in range(10): await process_frame
		line("banner-%s-%d" % [setup[0], setup[1]], g.message.text)
		line("progress-%s-%d" % [setup[0], setup[1]], g.progress_label.text)
		g.toggle_pause()
		for i in range(3): await process_frame
		line("pause-%s-%d" % [setup[0], setup[1]], g.message.text)
		g.toggle_pause()
		g.running = false
		for i in range(3): await process_frame
	# The guide's own text and section order.
	var guide = load("res://scripts/visuals/how_to_play.gd")
	line("guide-order", str(guide.display_order(false)))
	for section in guide.SECTIONS:
		line("guide-%s" % section[0], section[1])
	g.queue_free(); await process_frame
	quit(0)
