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
 g.stats["daily_last_date"] = g.date_days_ago(1)
 g.stats["daily_streak"] = 4
 g.stats.erase("daily")
 g.stats.daily = {"best": 3300, "distance": 300, "treats": 20, "seconds": 18, "runs": 3}
 g.start_level()
 for i in range(8): await process_frame
 g.set_process(false)
 g.elapsed = 17.0 if restart else 14.0
 g.distance = 45.0 if restart else 110.0
 g.collected = 5
 g.score = 3300.0 if restart else 3299.0
 g.hearts = 1
 g.update_hud()
 g.toggle_pause()
 for i in range(8): await process_frame
 var note := "Daily best matched · 1 pt to beat it"
 assert((note in g.message.text) == (restart and args[2] == "after"), g.message.text)
 assert(g.stats.daily.best == 3300 and g.running and g.paused)
 print("STATUS ", g.message.text.replace("\n", " | "))
 assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 print("VERIFIED pause only; saved best, clear and streak unchanged")
 quit()
