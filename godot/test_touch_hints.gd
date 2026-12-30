extends SceneTree
# C2400bi: a phone has no Space bar and no arrow keys. Every in-run hint must drop
# the keyboard half when the device has no keyboard, and keep it on desktop.
const HUD = preload("res://scripts/visuals/hud_theme.gd")
const BANNED := ["Space", "←", "Down key", "Left/Right", " or Down"]
var bad := 0
func check(ok: bool, what: String) -> void:
	if not ok:
		bad += 1
		print("FAIL %s" % what)
func _init(): call_deferred("run")
func run():
	for level in range(6):
		for buttons in [true, false]:
			var text: String = HUD.story_hint(level, buttons, true)
			for word in BANNED:
				check(not text.contains(word), "story %d buttons=%s keeps '%s' on touch: %s" % [level, buttons, word, text])
	for mode in ["chase", "mission", "easy", "normal", "hard", "daily"]:
		for buttons in [true, false]:
			var text: String = HUD.mode_hint(mode, buttons, true)
			for word in BANNED:
				check(not text.contains(word), "mode %s buttons=%s keeps '%s' on touch: %s" % [mode, buttons, word, text])
	for buttons in [true, false]:
		var text: String = HUD.block_input_hint(buttons, true)
		for word in BANNED:
			check(not text.contains(word), "endless hint buttons=%s keeps '%s' on touch: %s" % [buttons, word, text])
	# The desktop wording is untouched.
	check(HUD.story_hint(0, true, false) == "Bales: JUMP/Space.\nBees: LEFT/RIGHT.", "desktop chapter 1 hint unchanged")
	check(HUD.story_hint(0, false, false) == "Bales: swipe up/Space.\nBees: swipe sideways/← →.", "desktop swipe chapter 1 hint unchanged")
	check(HUD.block_input_hint(true, false) == "Low: JUMP/Space. Tall: LEFT/RIGHT.", "desktop endless hint unchanged")
	check(HUD.story_hint(0, true, true) == "Bales: JUMP.\nBees: LEFT/RIGHT.", "touch chapter 1 names the pads only")
	# C2400bk: the reference opens on the section for the controls in hand.
	var guide = load("res://scripts/visuals/how_to_play.gd")
	var desktop: Array = guide.display_order(false)
	var touch: Array = guide.display_order(true)
	check(desktop.size() == guide.SECTIONS.size(), "desktop guide keeps every section")
	check(desktop == range(guide.SECTIONS.size()), "desktop guide opens on the keyboard section")
	var touch_first: String = guide.SECTIONS[touch[0]][0]
	check(touch_first == "TOUCH", "touch guide opens on the TOUCH section, got %s" % touch_first)
	var seen := {}
	for idx in touch: seen[idx] = true
	check(seen.size() == guide.SECTIONS.size(), "touch order keeps every section exactly once")
	if bad == 0: print("PASS touch hints drop the keyboard half on a phone and keep it on desktop")

	quit(1 if bad > 0 else 0)
