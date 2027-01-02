extends SceneTree
# C2400ds: the pause card after changing a control setting on it. The card text
# goes through touch_hint_text when the card opens (C2400bm), but the Settings
# handler that rebuilds it for a changed control scheme writes message.text
# directly. This probe pauses a Mission run on a touch device, toggles Movement
# buttons off from the pause card's own Settings, and reads the advice line.
# usage: godot --headless --path . --script res://tools/c2400ds-pause-after-setting.gd
var g
var fails := 0

func _init(): call_deferred("run")

func check(label: String, ok: bool, detail: String) -> void:
	print("%s %s (%s)" % ["PASS" if ok else "FAIL", label, detail])
	if not ok: fails += 1

func find_check(node: Node, label: String) -> CheckButton:
	if node is CheckButton and node.text == label: return node
	for child in node.get_children():
		var hit := find_check(child, label)
		if hit != null: return hit
	return null

func run():
	g = load("res://scenes/main.tscn").instantiate()
	root.add_child(g)
	for i in range(6): await process_frame
	g.options.sound = false
	g.options.motion = false
	g.options.buttons = true
	g.touch_hints_override = 1 # a device with no keyboard
	root.size = Vector2i(390, 844)
	for i in range(6): await process_frame
	g.mode = "mission"
	g.start_level()
	g.stop_audio()
	for i in range(20): await process_frame
	g.mission_phase = 0
	g.mission_cores = 2
	g.toggle_pause()
	for i in range(10): await process_frame
	var opening: String = g.message.text
	print("card on pause: %s" % opening.replace("\n", " | "))
	check("the card that opens on pause names only the pad", not opening.contains("Space"), opening.replace("\n", " | "))
	# Change the control scheme from the pause card's own Settings.
	g.open_settings()
	for i in range(6): await process_frame
	var toggle := find_check(g.popup_stack.back(), "Movement buttons")
	if toggle == null:
		print("FAIL settings toggle not found")
		g.queue_free(); await process_frame; quit(1); return
	toggle.button_pressed = false
	for i in range(10): await process_frame
	var after: String = g.message.text
	print("card after toggling Movement buttons off: %s" % after.replace("\n", " | "))
	check("the rebuilt card still names only the pad", not after.contains("Space"), after.replace("\n", " | "))
	check("the rebuilt card follows the new scheme", after.contains("swipe up"), after.replace("\n", " | "))
	# And the same for the story guardian pause card.
	g.queue_free(); await process_frame
	g = load("res://scenes/main.tscn").instantiate()
	root.add_child(g)
	for i in range(6): await process_frame
	g.options.sound = false; g.options.motion = false; g.options.buttons = true
	g.touch_hints_override = 1
	g.mode = "story"; g.level = 5; g.pieces = g.PIECES.slice(0, 5)
	g.start_level(); g.stop_audio()
	for i in range(20): await process_frame
	g.toggle_pause()
	for i in range(6): await process_frame
	g.open_settings()
	for i in range(6): await process_frame
	var toggle2 := find_check(g.popup_stack.back(), "Movement buttons")
	if toggle2 != null:
		toggle2.button_pressed = false
		for i in range(10): await process_frame
		var after2: String = g.message.text
		print("guardian card after toggle: %s" % after2.replace("\n", " | "))
		check("the guardian card still names only the pad", not after2.contains("Space") or after2.contains("SWIPE"), after2.replace("\n", " | "))
	print("pause-after-setting: %d failure(s)" % fails)
	g.queue_free(); await process_frame
	quit(0 if fails == 0 else 1)
