extends SceneTree
# C2400af: the C2399az invariant sweep widened to every mode, with a record
# check at the end of each run. Looks for a score that goes backwards, a
# distance or clock that turns negative or NaN, hearts outside 0..3, entities
# piling up, or a finished run that fails to write its record.
func _init(): call_deferred("run")
func run():
	var g = load("res://scenes/main.tscn").instantiate()
	root.add_child(g)
	for i in range(10): await process_frame
	g.options.sound = false
	g.options.motion = false
	var bad := 0
	var modes := ["story", "easy", "normal", "hard", "chase", "mission", "daily"]
	for run_i in range(modes.size()):
		var mode: String = modes[run_i]
		seed(1200 + run_i)
		g.rng.seed = 1200 + run_i
		g.mode = mode
		g.level = 0
		g.pieces = []
		g.start_level()
		g.stop_audio()
		var before_runs: int = int(g.stats.get(mode, {}).get("runs", 0))
		var last_score := 0.0
		var n := 0
		while n < 1600 and g.running:
			if g.hearts <= 1: g.hearts = 3
			if g.rng.randf() < 0.06: g.input_action(g.rng.randi_range(1, 3))
			g._process(1.0 / 60.0)
			n += 1
			if n % 20 == 0: await process_frame
			if g.hearts < 0 or g.hearts > 3:
				print("VIOLATION hearts=%d mode=%s step=%d" % [g.hearts, mode, n]); bad += 1
			if g.distance < 0 or is_nan(g.distance) or is_inf(g.distance):
				print("VIOLATION distance=%s mode=%s step=%d" % [str(g.distance), mode, n]); bad += 1
			if g.score < last_score - 0.001:
				print("VIOLATION score dropped %s -> %s mode=%s step=%d" % [str(last_score), str(g.score), mode, n]); bad += 1
			last_score = g.score
			if g.elapsed < 0 or is_nan(g.elapsed) or is_inf(g.elapsed):
				print("VIOLATION elapsed=%s mode=%s step=%d" % [str(g.elapsed), mode, n]); bad += 1
			if g.entities.size() > 200:
				print("VIOLATION entities=%d mode=%s step=%d" % [g.entities.size(), mode, n]); bad += 1
		# the run has ended: let the results card build
		for i in range(30): g._process(1.0 / 60.0)
		var after_runs: int = int(g.stats.get(mode, {}).get("runs", 0))
		var card := String(g.message.text).replace("\n", " | ").substr(0, 90)
		print("mode=%s steps=%d dist=%d score=%d runs %d->%d still_running=%s card=%s" % [mode, n, int(g.distance), int(g.score), before_runs, after_runs, g.running, card])
		# Story keeps per-level attempts rather than a run counter, and a run
		# still going at the frame cap has written nothing yet - neither is a
		# missing record, so only check the modes that count runs and only
		# once the run has actually ended.
		if not g.running and mode != "story" and after_runs <= before_runs:
			print("VIOLATION no record written mode=%s runs %d->%d" % [mode, before_runs, after_runs]); bad += 1
		if card.strip_edges() == "":
			print("VIOLATION empty results card mode=%s" % mode); bad += 1
	print("TOTAL VIOLATIONS ", bad)
	quit(0)
