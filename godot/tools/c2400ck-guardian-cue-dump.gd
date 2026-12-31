extends SceneTree
# C2400ck: every cue the Guardian fight puts on screen, collected by playing the
# whole fight in-engine. The point is a list to hold against HOW TO PLAY's
# GUARDIAN FIGHTS section - a cue the guide never names is a player reading a
# label with no explanation.
# usage: godot --headless --path godot --script res://tools/c2400ck-guardian-cue-dump.gd
var g
var seen := {}
func _init(): call_deferred("run")
func note(prefix: String, text: String) -> void:
	var key := "%s|%s" % [prefix, text.replace("\n", " / ")]
	seen[key] = int(seen.get(key, 0)) + 1
func run():
	g = load("res://scenes/main.tscn").instantiate()
	root.add_child(g)
	await process_frame
	g.set_process(false)
	g.options.buttons = true
	g.options.sound = false
	# Force the phone wording: the fight's cues go through touch_hint_text().
	g.touch_hints_override = 1
	g.mode = "story"; g.level = 5; g.pieces = g.PIECES.duplicate()
	g.start_level()
	g.stop_audio()
	for t in range(7000):
		# Keep the fight going: top the hearts up and fire whenever the shield is open.
		if g.guardian_combat():
			g.hearts = 3
			if g.last_open:
				g.lane = g.boss_lane
				if is_instance_valid(g.boss) and is_instance_valid(g.player):
					g.player.position.x = g.boss.position.x
				if t % 6 == 0: g.input_action(3)
			var bolt_lane = g.approaching_guardian_bolt_lane()
			if bolt_lane >= 0 and g.lane == bolt_lane and bolt_lane >= 0:
				g.input_action(0)
		g._process(1.0 / 60.0)
		note("progress", g.progress_label.text)
		note("message", g.message.text)
		note("status", g.status_label.text)
		if g.finale or not g.running: break
	var keys := seen.keys()
	keys.sort()
	for k in keys:
		print("CUE %s" % k)
	print("distinct %d" % keys.size())
	g.queue_free(); await process_frame
	quit(0)
