extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.options.sound = false
 g.options.light = true
 g.options.banners = true
 g.mode = "daily"
 g.stats["daily_last_date"] = g.daily_date()
 g.stats["daily_streak"] = 4
 var best := 1234500 if args[2] == "record" else 0
 g.stats["daily"] = {"best": best, "runs": 2}
 g.start_level()
 g.set_process(false)
 var expected: String
 if best > 0: expected = "Beat 1,234,500 pts on the same 300m route." if args[1] == "before" else "Same route. Beat 1,234,500 pts."
 else: expected = "Set a score on the same 300m route." if args[1] == "before" else "Same route. Set your first score."
 assert(g.message.text.begins_with(expected + "\n"), g.message.text)
 for i in range(8): await process_frame
 assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 assert(g.stats.daily_last_date == g.daily_date() and g.rng.seed == g.daily_seed())
 assert(g.stats.daily_streak == 4 and g.stats.daily.best == best and g.stats.daily.runs == 2)
 print("VERIFIED ", g.message.text.replace("\n", " | "), "; same route, saved clear, streak and best unchanged")
 quit()
