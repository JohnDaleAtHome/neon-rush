extends SceneTree
# C2400cl: every cue the Shadow modes put on screen, collected by playing them.
# Chase and the Shadow Comet chapter carry the most status text in the game
# (gap, band, treat counts, shield lines); the list is for holding against the
# guide's CHASE and SHADOW COMET paragraphs.
# usage: godot --headless --path godot --script res://tools/c2400cl-chase-cue-dump.gd
var g
func _init(): call_deferred("run")
func dump(label: String, frames: int) -> void:
	var seen := {}
	for t in range(frames):
		g.hearts = 3
		g._process(1.0 / 60.0)
		for pair in [["progress", g.progress_label], ["message", g.message], ["status", g.status_label]]:
			var text: String = pair[1].text.replace("\n", " / ")
			if text.strip_edges().is_empty(): continue
			# Collapse the running numbers so one shape stands for every value.
			var shape := ""
			for ch in text:
				shape += "#" if ch >= "0" and ch <= "9" else ch
			seen["%s|%s" % [pair[0], shape]] = true
		if not g.running: break
	var keys := seen.keys(); keys.sort()
	for k in keys: print("CUE %s %s" % [label, k])
	print("DONE %s distinct %d" % [label, keys.size()])
func run():
	g = load("res://scenes/main.tscn").instantiate()
	root.add_child(g)
	await process_frame
	g.set_process(false)
	g.options.buttons = true
	g.options.sound = false
	# Chase: the gap, the band and the shield lines.
	g.mode = "chase"; g.start_level(); g.stop_audio()
	dump("chase", 2400)
	g.running = false
	for i in range(3): await process_frame
	# Shadow Comet is story chapter 5 (index 4).
	g.mode = "story"; g.level = 4; g.pieces = g.PIECES.slice(0, 4)
	g.start_level(); g.stop_audio()
	dump("comet", 2400)
	g.queue_free(); await process_frame
	quit(0)
