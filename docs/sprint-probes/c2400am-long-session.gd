extends SceneTree
# C2400am: 25 short runs in one session. Players do sit and play for a while;
# nothing so far has checked that a long session keeps its history capped, its
# totals honest and its node count flat.
func _init(): call_deferred("run")
func run():
	var g = load("res://scenes/main.tscn").instantiate()
	root.add_child(g)
	for i in range(10): await process_frame
	g.options.sound = false
	g.options.motion = false
	g.options.buttons = true
	g.apply_options()
	# the default Godot user dir may carry a saved stats file, so count deltas
	var runs_before: int = int(g.stats.get("normal", {}).get("runs", 0))
	var totals_before: int = int(g.totals.get("runs", 0))
	var nodes_start: int = int(Performance.get_monitor(Performance.OBJECT_NODE_COUNT))
	var mem_start: int = int(OS.get_static_memory_usage())
	var bad := 0
	for run_i in range(25):
		g.mode = "normal"
		g.level = 0
		g.pieces = []
		g.start_level()
		g.stop_audio()
		# a short run: step until the game ends it, with a cap
		var n := 0
		while n < 900 and g.running:
			g._process(1.0 / 60.0)
			n += 1
			if n % 30 == 0: await process_frame
		for i in range(10): g._process(1.0 / 60.0)
		var hist: int = g.history.size()
		var runs: int = int(g.stats.get("normal", {}).get("runs", 0))
		var totals: int = int(g.totals.get("runs", 0))
		var ents: int = g.entities.size()
		if hist > g.HISTORY_LIMIT:
			print("!! VIOLATION history %d over limit at run %d" % [hist, run_i + 1]); bad += 1
		if runs - runs_before != run_i + 1:
			print("!! VIOLATION normal runs +%d after %d runs" % [runs - runs_before, run_i + 1]); bad += 1
		if totals - totals_before != run_i + 1:
			print("!! VIOLATION totals.runs +%d after %d runs" % [totals - totals_before, run_i + 1]); bad += 1
		if ents > 200:
			print("!! VIOLATION entities %d at run %d" % [ents, run_i + 1]); bad += 1
		if run_i % 8 == 7:
			var nodes: int = int(Performance.get_monitor(Performance.OBJECT_NODE_COUNT))
			print("!! after run %d: history=%d nodes=%d (+%d) mem=%d KB (+%d)" % [run_i + 1, hist, nodes, nodes - nodes_start, int(OS.get_static_memory_usage()) / 1024, (int(OS.get_static_memory_usage()) - mem_start) / 1024])
	var nodes_end: int = int(Performance.get_monitor(Performance.OBJECT_NODE_COUNT))
	print("!! final: history=%d nodes=%d (+%d) mem=%d KB (+%d)" % [g.history.size(), nodes_end, nodes_end - nodes_start, int(OS.get_static_memory_usage()) / 1024, (int(OS.get_static_memory_usage()) - mem_start) / 1024])
	print("!! TOTAL VIOLATIONS %d" % bad)
	quit(0)
