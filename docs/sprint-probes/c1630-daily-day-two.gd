extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.light = true
 g.options.motion_system = false
 g.options.motion = false
 g.options.buttons = OS.get_cmdline_user_args()[1] == "844x390"
 g.mode = "daily"
 g.stats.erase("daily_last_date")
 g.stats.erase("daily_streak")
 g.start_level()
 g.rng.seed = hash(g.date_days_ago(1)) & 0x7fffffff
 assert(g.rng.seed != g.daily_seed())
 g.score = 810
 g.elapsed = 44.0
 g.distance = g.DAILY_GOAL - 0.05
 g.collected = 5
 g.spawn_time = 999.0
 g._process(0.025)
 var args := OS.get_cmdline_user_args()
 for i in range(8): await process_frame
 assert(not g.running and g.stats.daily_streak == 1 and g.action.text == "REPLAY DAILY" and args[2] in g.message.text)
 assert("Next run uses today's new route." in g.message.text)
 print("STATUS ", g.action.text, " / ", g.message.text.replace("\n", " / "))
 quit(0 if root.get_viewport().get_texture().get_image().save_png(args[0]) == OK else 1)
