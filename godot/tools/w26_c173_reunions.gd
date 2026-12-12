extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.options.sound = false
 g.mode = "story"
 g.start_level()
 g.stop_audio()
 g.campaign_run_recorded = false
 g.record_story_attempt("reunion")
 g.campaign_run_recorded = false
 g.record_story_attempt("reunion")
 g.campaign_run_recorded = false
 g.record_story_attempt("bell")
 print("REUNIONS=", g.stats.story.get("reunions", 0), " RUNS=", g.stats.story.get("runs", 0))
 print("TEXT=", g.mode_records_text("story", g.stats.story).replace("\n", " | "))
 print("NOREC=", g.mode_records_text("story", {}).replace("\n", " | "))
 var g2 = load("res://scenes/main.tscn").instantiate()
 root.add_child(g2)
 for i in range(8): await process_frame
 g2.load_stats()
 print("LOADED_REUNIONS=", g2.stats.get("story", {}).get("reunions", -1))
 quit(0)
