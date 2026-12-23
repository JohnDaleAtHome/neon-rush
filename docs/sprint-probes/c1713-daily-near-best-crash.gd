extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var prior_route := args[1] == "prior"
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.options.sound = false
 g.options.light = true
 g.options.motion_system = false
 g.options.motion = true
 g.mode = "daily"
 g.stats["daily"] = {"best": 1319, "distance": 282, "treats": 8, "seconds": 18, "runs": 1}
 g.stats.erase("daily_last_date")
 g.stats.erase("daily_streak")
 g.start_level()
 g.set_process(false)
 if prior_route: g.rng.seed = hash(g.date_days_ago(1)) & 0x7fffffff
 g.score = 1250.0
 g.distance = 281.0 if prior_route else 260.0
 g.elapsed = 18.0
 g.collected = 8
 g.guard = 0.0
 g.last_hit_kind = "low"
 g.hurt()
 for i in range(8): await process_frame
 assert(not g.running and g.stats.daily.best == 1319 and not g.stats.has("daily_last_date") and not g.stats.has("daily_streak"))
 assert(g.message.text.begins_with("DAILY NOT CLEARED"))
 assert(("69 pts shy of Daily best" in g.message.text) == (args[2] == "after"), g.message.text)
 if prior_route:
  assert("Prior route · 19m short of today's clear" in g.message.text and "Next run uses today's new route." in g.message.text)
  assert(g.action.text == "START TODAY'S DAILY")
 else:
  assert("40m short of your first Daily clear" in g.message.text and "Same route until local midnight." in g.message.text)
  assert(g.action.text == "RETRY DAILY")
 print("STATUS ", g.message.text.replace("\n", " | "))
 assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 print("VERIFIED Near miss; no clear or streak awarded")
 quit()
