extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 assert(not g.apply_stats_data({"records":[],"history":{}}))
 assert(g.apply_stats_data({"records":{"normal":{"best":12345,"runs":7}},"history":[{"mode":"normal","score":100,"distance":20,"treats":2,"seconds":3,"completed_at":"2026-10-31T12:00:00Z"},{"mode":"hard","score":-1},{"mode":"fake","score":1}]}))
 assert(g.stats.normal.best == 12345 and g.stats.normal.runs == 7 and g.history.size() == 1)
 var normal := {"mode":"normal","score":100,"distance":20,"treats":2,"seconds":3,"outcome":"The shadow caught up. Treats push it back."}
 var legacy := {"mode":"easy","score":100,"distance":20,"treats":2,"seconds":3}
 assert(g.apply_stats_data({"records":{},"history":[normal,legacy]}))
 assert(g.history[0].get("outcome") == normal.outcome)
 assert(not g.history[1].has("outcome"))
 assert(g.apply_stats_data({"records":{"normal":{"best":"bad","runs":-1}},"history":[]}))
 assert(g.stats.normal.best == 0 and g.stats.normal.runs == 0)
 var today: String = g.daily_date()
 assert(g.apply_stats_data({"records":{"daily_last_date":today,"daily_streak":3.0},"history":[]}))
 assert(g.stats.get("daily_last_date") == today and g.stats.get("daily_streak") == 3)
 g.refresh_mode_bests()
 var daily_index: int = g.mode_names.find("daily")
 assert(g.mode_select.get_item_text(daily_index) == "DAILY - done today - 3 day streak")
 assert(g.apply_stats_data({"records":{"daily_last_date":today,"daily_streak":2.5},"history":[]}))
 assert(g.stats.get("daily_last_date") == today and not g.stats.has("daily_streak"))
 assert(g.apply_stats_data({"records":{"daily_last_date":"not a date","daily_streak":3},"history":[]}))
 assert(not g.stats.has("daily_last_date") and not g.stats.has("daily_streak"))
 print("PASS stats backup schema, exact best/run restoration, invalid rows/metrics rejected")
 quit()
