extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.options.sound = false
 g.mode = "mission"
 g.start_level()
 g.stop_audio()
 # failed mission: guardian alive
 g.campaign_run_recorded = false
 g.record_endless_attempt("Three hits ended the mission.")
 print("FAIL completions=", g.stats.mission.get("completions", 0))
 # successful mission: guardian calmed
 g.campaign_run_recorded = false
 g.boss_hp = 0
 g.record_endless_attempt("Mission complete! Mochi gathered, frost crossed, guardian calmed.")
 print("WIN completions=", g.stats.mission.get("completions", 0), " runs=", g.stats.mission.get("runs", 0))
 print("TEXT=", g.mode_records_text("mission", g.stats.mission).replace("\n", " | "))
 print("NOREC=", g.mode_records_text("mission", {}).replace("\n", " | "))
 var g2 = load("res://scenes/main.tscn").instantiate()
 root.add_child(g2)
 for i in range(8): await process_frame
 g2.load_stats()
 print("LOADED=", g2.stats.get("mission", {}).get("completions", -1))
 quit(0)
