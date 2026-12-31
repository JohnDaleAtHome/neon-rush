extends SceneTree
# C2400cm: every cue Mission and the Daily put on screen, by playing them.
# Mission carries the mochi/crossing/Guardian sequence and the Daily carries the
# goal, the halfway line and the streak card - the last two modes with no cue
# dump. Shapes only: running numbers collapse to '#'.
# usage: godot --headless --path godot --script res://tools/c2400cm-mission-daily-cues.gd
var g
var seen := {}
func _init(): call_deferred("run")
func note(label: String, control: Label) -> void:
	var text: String = control.text.replace("\n", " / ")
	if text.strip_edges().is_empty(): return
	var shape := ""
	for ch in text: shape += "#" if ch >= "0" and ch <= "9" else ch
	seen["%s|%s" % [label, shape]] = true
func sample(tag: String) -> void:
	note(tag + " progress", g.progress_label)
	note(tag + " message", g.message)
	note(tag + " status", g.status_label)
func run():
	g = load("res://scenes/main.tscn").instantiate()
	root.add_child(g)
	await process_frame
	g.set_process(false)
	g.options.buttons = true
	g.options.sound = false
	# Mission: the mochi phase, then the crossing, then the Guardian.
	g.mode = "mission"; g.start_level(); g.stop_audio()
	for t in range(1800):
		g.hearts = 3
		g._process(1.0 / 60.0)
		sample("mission")
		if t == 300: g.collected = 3
		if t == 600: g.collected = 5
		if t == 900: g.collected = 6
		if not g.running: break
	g.running = false
	for i in range(3): await process_frame
	# Daily: the start chip, the halfway line, then the clear card.
	g.mode = "daily"; g.start_level(); g.stop_audio()
	for t in range(120):
		g.hearts = 3
		g._process(1.0 / 60.0)
		sample("daily")
	g.distance = float(g.DAILY_GOAL)
	for t in range(120):
		g._process(1.0 / 60.0)
		sample("dailyclear")
	var keys := seen.keys(); keys.sort()
	for k in keys: print("CUE %s" % k)
	print("distinct %d" % keys.size())
	g.queue_free(); await process_frame
	quit(0)
