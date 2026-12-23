extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var prior := args[1] == "restart"
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.options.sound = false
 g.options.light = true
 g.options.motion_system = false
 g.options.motion = true
 g.mode = "daily"
 g.stats["daily_last_date"] = g.daily_date()
 g.stats["daily_streak"] = 4
 g.stats[g.mode] = {"best": 3300, "distance": 300, "treats": 20, "seconds": 18, "runs": 3}
 g.start_level()
 for i in range(8): await process_frame
 g.set_process(false)
 g.elapsed = 6.0
 g.score = 2900.0
 if prior: g.rng.seed = g.daily_seed() + 1
 g.distance = 150.0
 g.collected = 0
 g.update_hud()
 g.toggle_pause()
 for i in range(8): await process_frame
 var expected := "Today's clear is kept." if args[2] == "before" else "Today's clear and 4-day streak are kept."
 assert(expected in g.message.text, g.message.text)
 assert(g.running and g.paused and g.stats[g.mode].runs == 3 and g.stats.daily_streak == 4)
 assert(("Prior replay:" in g.message.text) == prior, g.message.text)
 print("STATUS ", g.message.text.replace("\n", " | "))
 assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 print("VERIFIED pause only; nothing saved")
 quit()
