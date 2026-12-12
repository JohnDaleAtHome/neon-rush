extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.options.sound = false
 g.mode = "normal"
 g.start_level()
 g.stop_audio()
 g.campaign_run_recorded = false
 g.record_endless_attempt("Three hits ended this journey.")
 print("NOGOLD golds=", g.stats.normal.get("golds", 0))
 g.campaign_run_recorded = false
 g.run_goal = true
 g.record_endless_attempt("Three hits ended this journey.")
 print("GOLD golds=", g.stats.normal.get("golds", 0), " runs=", g.stats.normal.get("runs", 0))
 print("TEXT=", g.mode_records_text("normal", g.stats.normal).replace("\n", " | "))
 print("NOREC=", g.mode_records_text("normal", {}).replace("\n", " | "))
 var g2 = load("res://scenes/main.tscn").instantiate()
 root.add_child(g2)
 for i in range(8): await process_frame
 g2.load_stats()
 print("LOADED=", g2.stats.get("normal", {}).get("golds", -1))
 quit(0)
