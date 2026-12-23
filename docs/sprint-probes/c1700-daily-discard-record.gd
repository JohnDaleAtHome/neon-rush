extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.options.sound = false
 g.options.light = true
 g.options.motion_system = false
 g.options.motion = true
 var restart := args[1] == "restart"
 g.mode = "daily"
 g.stats["daily_last_date"] = g.daily_date() if restart else g.date_days_ago(1)
 g.stats["daily_streak"] = 4 if restart else 1
 g.stats.erase("daily")
 if restart: g.stats.daily = {"best": 3300, "distance": 300, "treats": 20, "seconds": 18, "runs": 3}
 g.start_level()
 for i in range(8): await process_frame
 g.set_process(false)
 g.elapsed = 17.0 if restart else 14.0
 g.distance = 45.0 if restart else 110.0
 g.rng.seed = hash(g.date_days_ago(1)) & 0x7fffffff
 g.collected = 5
 g.score = 4567.0 if restart else 1319.0
 g.hearts = 1
 if restart: g.shield = true
 g.update_hud()
 g.toggle_pause()
 if restart: g.fresh_button.pressed.emit()
 else: g.menu_button.pressed.emit()
 for i in range(8): await process_frame
 assert(g.running and g.paused and g.rng.seed != g.daily_seed() and g.distance == (45.0 if restart else 110.0) and g.action.text == "KEEP RUN")
 assert(g.message.text.split("\n")[2 if restart else 1] == ("Prior replay: 255m to finish." if restart else "Prior route: 190m to today's clear."), g.message.text)
 assert(not restart or g.message.text.split("\n")[1] == "Restart at 0m on today's new route.")
 assert(("Today's clear and 4-day streak are kept." if restart else "Clear today for a 2-day streak.") in g.message.text)
 var note := "New Daily best: 4,567 pts." if restart else "First Daily score: 1,319 pts."
 assert((note in g.message.text) == (args[2] == "after"), g.message.text)
 if restart: assert(g.message.text.ends_with("Restart loses your mint shield."))
 assert(int(g.stats.get("daily", {}).get("best", 0)) == (3300 if restart else 0))
 print("STATUS ", g.message.text.replace("\n", " | "))
 assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 if restart: g.fresh_button.pressed.emit()
 else: g.menu_button.pressed.emit()
 assert(g.stats.daily.best == (4567 if restart else 1319) and g.history[0].outcome.begins_with("discarded"))
 assert(int(g.stats.daily_streak) == (4 if restart else 1))
 assert(g.stats.daily_last_date == (g.daily_date() if restart else g.date_days_ago(1)))
 print("VERIFIED Daily score saved, clear date and streak did not change")
 quit()
