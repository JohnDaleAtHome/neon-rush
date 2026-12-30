extends SceneTree
# C2400bm: a card read on a phone names only the controls a phone has. The retry
# card, the pause card and every other beat card drop the keyboard half of an
# input hint on a touch device and keep it on desktop.
func _init(): call_deferred("run")

func run():
	var g = load("res://scenes/main.tscn").instantiate()
	root.add_child(g)
	await process_frame
	g.set_process(false)
	var low := "A low block ended the run.\nLow block: JUMP or Space as it nears."
	assert(g.touch_hint_text(low, true) == "A low block ended the run.\nLow block: JUMP as it nears.")
	assert(g.touch_hint_text(low, false) == low)
	assert(g.touch_hint_text("Low: swipe up or press Space as it nears.", true) == "Low: swipe up as it nears.")
	assert(g.touch_hint_text("Arch: SLIDE or Down.\nLow block: JUMP or Space.", true) == "Arch: SLIDE.\nLow block: JUMP.")
	assert(g.touch_hint_text("Bolt: LEFT/RIGHT at lock-on.\nOr JUMP/Space as it nears.", true) == "Bolt: LEFT/RIGHT at lock-on.\nOr JUMP as it nears.")
	assert(g.touch_hint_text("Ring: all lanes.\nSwipe up/Space at the shadow bar.", true) == "Ring: all lanes.\nSwipe up at the shadow bar.")
	# Applying it twice must not keep chewing at the text.
	var once: String = g.touch_hint_text(low, true)
	assert(g.touch_hint_text(once, true) == once)
	# The pause card itself runs through it, on both kinds of device.
	g.mode = "mission"
	g.options.buttons = true
	g.start_level()
	g.touch_hints_override = 0
	g.toggle_pause()
	var desktop_card: String = g.message.text
	assert(desktop_card.contains("Low blocks: JUMP or Space."), desktop_card)
	g.toggle_pause()
	g.touch_hints_override = 1
	g.toggle_pause()
	var touch_card: String = g.message.text
	assert(not touch_card.contains("Space"), touch_card)
	# Only that one row changed - every other line of the card is identical.
	var want: String = desktop_card.replace("Low blocks: JUMP or Space.", "Low blocks: JUMP.")
	assert(touch_card == want, "touch pause card:\n%s\nwant:\n%s" % [touch_card, want])
	g.toggle_pause()
	g.touch_hints_override = -1
	# A beat card goes through the same transform.
	g.touch_hints_override = 1
	g.show_beat("RUN OVER", "A low block ended the run.\nLow block: JUMP or Space as it nears.", "RETRY")
	assert(not g.message.text.contains("Space"), g.message.text)
	assert(g.message.text.contains("Low block: JUMP as it nears."), g.message.text)
	g.touch_hints_override = 0
	g.show_beat("RUN OVER", "A low block ended the run.\nLow block: JUMP or Space as it nears.", "RETRY")
	assert(g.message.text.contains("Low block: JUMP or Space as it nears."), g.message.text)
	g.touch_hints_override = -1
	# C2400bn: the live cues on the status strip and the run banner too.
	g.touch_hints_override = 0
	var desk_bolt: String = g.guardian_bolt_jump_cue("OPEN")
	var desk_frost: String = g.frost_crossing_controls()
	var desk_mission: String = g.mission_frost_controls()
	g.touch_hints_override = 1
	assert(g.guardian_bolt_jump_cue("OPEN") == desk_bolt.replace("JUMP/SPACE", "JUMP"), g.guardian_bolt_jump_cue("OPEN"))
	assert(not g.guardian_bolt_jump_cue("OPEN").contains("Space"), g.guardian_bolt_jump_cue("OPEN"))
	assert(not g.frost_crossing_controls().contains("Space"), g.frost_crossing_controls())
	assert(not g.mission_frost_controls().contains("Space"), g.mission_frost_controls())
	assert(g.frost_crossing_controls() == desk_frost.replace("JUMP or Space", "JUMP").replace("SLIDE or Down", "SLIDE"), g.frost_crossing_controls())
	assert(g.mission_frost_controls() == desk_mission.replace("JUMP or Space", "JUMP").replace("SLIDE or Down", "SLIDE"), g.mission_frost_controls())
	# C2400bn: the status strip's own wording, which is upper case.
	assert(g.touch_hint_text("STAY GROUNDED · THEN JUMP/SPACE", true) == "STAY GROUNDED · THEN JUMP")
	assert(g.touch_hint_text("JUMP/SPACE AT SHADOW BAR", true) == "JUMP AT SHADOW BAR")
	assert(g.touch_hint_text("STAY GROUNDED · THEN SWIPE UP/SPACE", true) == "STAY GROUNDED · THEN SWIPE UP")
	assert(g.touch_hint_text("JUMP/SPACE AT SHADOW BAR", false) == "JUMP/SPACE AT SHADOW BAR")
	# C2400bo: "Down" and "Left/Right" are keys too - the crossing banner and the
	# retry advice named them on a phone.
	assert(g.touch_hint_text("Arches: SLIDE or Down.\nLow blocks: JUMP or Space.", true) == "Arches: SLIDE.\nLow blocks: JUMP.")
	assert(g.touch_hint_text("Arch: swipe down or Down key.", true) == "Arch: swipe down.")
	assert(g.touch_hint_text("Swipe down or press Down as it nears.", true) == "Swipe down as it nears.")
	assert(g.touch_hint_text("Branch: swipe down/Down as it nears.", true) == "Branch: swipe down as it nears.")
	assert(g.touch_hint_text("Tall: swipe sideways or Left/Right. No jump.", true) == "Tall: swipe sideways. No jump.")
	assert(g.touch_hint_text("SLIDE or Down as it nears.", true) == "SLIDE as it nears.")
	assert(g.touch_hint_text("Arches: SLIDE or Down.", false) == "Arches: SLIDE or Down.")
	# C2400bq: the fight's opening line on a phone.
	g.touch_hints_override = 0
	assert(g.mission_guardian_intro() == "Match its lane: LEFT/RIGHT or ←/→.\nTap FIRE: 2 hits per shield opening.", g.mission_guardian_intro())
	g.touch_hints_override = 1
	assert(g.mission_guardian_intro() == "Match its lane: LEFT/RIGHT.\nTap FIRE: 2 hits per shield opening.", g.mission_guardian_intro())
	assert(not g.mission_guardian_intro().contains("←"), g.mission_guardian_intro())
	# C2400bs: the erase warning names a way out the device actually has.
	g.mode = "story"
	g.level = 2
	g.pieces = g.PIECES.slice(0, 2)
	g.running = false
	g.paused = false
	if is_instance_valid(g.opening_card): g.opening_card.show()
	g.message.text = g.illustrated_menu_text()
	g.touch_hints_override = 0
	g.fresh_button.text = "NEW STORY JOURNEY"
	g.on_fresh_pressed()
	var desk_warn: String = g.message.text
	assert(desk_warn.contains("Cancel: Esc, B / Circle, or switch modes."), desk_warn)
	g.fresh_button.text = "NEW STORY JOURNEY"
	g.touch_hints_override = 1
	g.on_fresh_pressed()
	var touch_warn: String = g.message.text
	assert(touch_warn.contains("Cancel: pick another mode, or leave this menu."), touch_warn)
	assert(not touch_warn.contains("Esc"), touch_warn)
	assert(not touch_warn.contains("Circle"), touch_warn)
	assert(touch_warn.replace("Cancel: pick another mode, or leave this menu.", "Cancel: Esc, B / Circle, or switch modes.") == desk_warn, touch_warn)
	g.touch_hints_override = -1
	print("PASS a card names only the controls the device has")
	quit(0)
