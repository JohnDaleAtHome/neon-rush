extends SceneTree
# C2400cv: the desktop branches of the three strings that were rewritten for
# touch devices, printed so they can be compared against the pre-deploy wording.
# usage: godot --headless --path godot --script res://tools/c2400cv-desktop-keys.gd
var g
func _init(): call_deferred("run")
func run():
	g = load("res://scenes/main.tscn").instantiate()
	root.add_child(g)
	for i in range(6): await process_frame
	g.set_process(false)
	if g.get("touch_hints_override") != null: g.touch_hints_override = 0
	g.options.sound = false
	g.options.buttons = true
	print("D guardian-intro-pads|%s" % g.mission_guardian_intro().replace("\n", " / "))
	g.options.buttons = false
	print("D guardian-intro-swipe|%s" % g.mission_guardian_intro().replace("\n", " / "))
	g.options.buttons = true
	# The erase warning: arm NEW STORY JOURNEY with a save behind it.
	g.stats["story"] = {"level": 3}
	g.pieces = g.PIECES.slice(0, 2)
	g.level = 3
	g.mode = "story"
	g.fresh_button.pressed.emit()
	for i in range(3): await process_frame
	print("D erase-warning|%s" % g.message.text.replace("\n", " / "))
	g.queue_free(); await packet_ready()
	quit(0)
func packet_ready(): await process_frame
