extends SceneTree
# C2400dt: the guardian pause card on a device with no keyboard. Every other card
# hint drops its key names; this probe prints the guardian card in its closed,
# open and not-lined-up states and flags any key name left on a phone.
# usage: godot --headless --path . --script res://tools/c2400dt-guardian-card.gd
var g
var fails := 0

func _init(): call_deferred("run")

func check(label: String, text: String) -> void:
	var leaks: Array = []
	for bad in ["Space", "press F", "Esc", "←", "→", "Down key"]:
		if text.contains(bad): leaks.append(bad)
	var ok := leaks.is_empty()
	print("%s %s (%s) :: %s" % ["PASS" if ok else "FAIL", label, ",".join(leaks), text.replace("\n", " | ")])
	if not ok: fails += 1

func run():
	g = load("res://scenes/main.tscn").instantiate()
	root.add_child(g)
	for i in range(6): await process_frame
	g.options.sound = false; g.options.motion = false; g.options.buttons = true
	g.touch_hints_override = 1
	g.mode = "mission"
	g.start_level(); g.stop_audio()
	for i in range(10): await process_frame
	g.mission_phase = 2
	g.boss_hp = 3
	g.lane = 1
	g.boss_lane = 1
	# Shield closed, lined up.
	g.last_open = false
	g.toggle_pause()
	for i in range(6): await process_frame
	check("mission guardian card, shield closed", g.message.text)
	g.toggle_pause()
	# Shield open, lined up.
	g.last_open = true
	g.toggle_pause()
	for i in range(6): await process_frame
	check("mission guardian card, shield open and lined up", g.message.text)
	g.toggle_pause()
	# Shield open, not lined up.
	g.lane = 0
	g.toggle_pause()
	for i in range(6): await process_frame
	check("mission guardian card, shield open, wrong lane", g.message.text)
	g.toggle_pause()
	# Story's guardian chapter, same fight.
	g.running = false
	g.queue_free(); await process_frame
	g = load("res://scenes/main.tscn").instantiate()
	root.add_child(g)
	for i in range(6): await process_frame
	g.options.sound = false; g.options.motion = false; g.options.buttons = true
	g.touch_hints_override = 1
	g.mode = "story"; g.level = 5; g.pieces = g.PIECES.slice(0, 5)
	g.start_level(); g.stop_audio()
	for i in range(10): await process_frame
	g.boss_hp = 3; g.lane = 1; g.boss_lane = 1
	g.last_open = true
	g.toggle_pause()
	for i in range(6): await process_frame
	check("story guardian card, shield open and lined up", g.message.text)
	g.toggle_pause()
	# The same card with the movement buttons off.
	g.options.buttons = false
	g.apply_options()
	g.toggle_pause()
	for i in range(6): await process_frame
	check("story guardian card, swipe mode", g.message.text)
	print("guardian card: %d failure(s)" % fails)
	g.queue_free(); await process_frame
	quit(0 if fails == 0 else 1)
