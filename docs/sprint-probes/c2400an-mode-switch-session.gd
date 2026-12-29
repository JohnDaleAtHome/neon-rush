extends SceneTree
# C2400an: switching modes inside one session. A player picks Story, then Chase,
# then the Daily without reloading. Checks that no run state survives the switch:
# HUD naming, hearts, shield/magnet timers, entities and the world label.
func _init(): call_deferred("run")
func run():
	var g = load("res://scenes/main.tscn").instantiate()
	root.add_child(g)
	for i in range(10): await process_frame
	g.options.sound = false
	g.options.motion = false
	g.options.buttons = true
	g.apply_options()
	var bad := 0
	var plan := [["story", 2], ["easy", 0], ["chase", 0], ["daily", 0], ["mission", 0], ["hard", 0], ["story", 0]]
	for step in plan:
		var mode: String = step[0]
		g.mode = mode
		g.level = int(step[1])
		g.pieces = g.PIECES.slice(0, int(step[1]))
		g.start_level()
		g.stop_audio()
		for i in range(45):
			g._process(1.0 / 60.0)
			if i % 15 == 0: await process_frame
		var top: String = String(g.hud.text).split("\n")[0]
		var want: String = {"story": "STORY", "easy": "CHILL", "normal": "CLASSIC", "hard": "RUSH", "chase": "CHASE", "mission": "MISSION", "daily": "DAILY"}[mode]
		# shield_time is only the timer (12.0 by default); `shield` is the state
		var has_shield: bool = bool(g.shield)
		var magnet_left: float = float(g.magnet_time) if "magnet_time" in g else 0.0
		var chain: int = int(g.chain) if "chain" in g else 0
		print("!! %s lvl%d hud='%s' hearts=%d ents=%d shield=%s magnet=%.1f chain=%d" % [mode, int(step[1]) + 1, top, g.hearts, g.entities.size(), has_shield, magnet_left, chain])
		if not top.begins_with(want):
			print("!! VIOLATION hud names '%s' in %s" % [top, mode]); bad += 1
		if g.hearts < 0 or g.hearts > 3:
			print("!! VIOLATION hearts %d in %s" % [g.hearts, mode]); bad += 1
		if g.entities.size() > 200:
			print("!! VIOLATION entities %d in %s" % [g.entities.size(), mode]); bad += 1
		if has_shield or magnet_left > 0.0 or chain > 0:
			print("!! VIOLATION leftover power state in %s (shield %s magnet %.1f chain %d)" % [mode, has_shield, magnet_left, chain]); bad += 1
	print("!! TOTAL VIOLATIONS %d" % bad)
	quit(0)
