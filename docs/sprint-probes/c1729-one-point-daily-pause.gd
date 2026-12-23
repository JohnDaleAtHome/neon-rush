extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var replay := args[1] == "restart"
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.options.sound = false
 g.options.light = true
 g.options.motion_system = false
 g.options.motion = true
 g.mode = "daily"
 g.stats["daily_last_date"] = g.daily_date() if replay else ""
 g.stats["daily_streak"] = 1 if replay else 0
 g.stats.erase(g.mode)
 g.start_level()
 for i in range(8): await process_frame
 g.set_process(false)
 g.elapsed = 6.0
 g.score = 1.0
 g.distance = 150.0
 g.collected = 0
 g.update_hud()
 g.toggle_pause()
 for i in range(8): await process_frame
 assert(("1 pt" in g.message.text and not "1 pts" in g.message.text) == (args[2] == "after") and ("1 pts" in g.message.text) == (args[2] == "before"), g.message.text)
 assert(g.running and g.paused and not g.stats.has(g.mode))
 assert(("Daily replay:" in g.message.text) == replay, g.message.text)
 print("STATUS ", g.message.text.replace("\n", " | "))
 assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 print("VERIFIED pause only; nothing saved")
 quit()
