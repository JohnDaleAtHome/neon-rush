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
 g.stats["daily_last_date"] = g.date_days_ago(1)
 g.stats["daily_streak"] = 7
 g.start_level()
 assert(g.rng.seed == g.daily_seed())
 g.score = 810
 g.elapsed = 44.0
 g.distance = 282.0
 g.collected = 5
 g.update_hud()
 g.toggle_pause()
 g.request_discard("restart")
 var args := OS.get_cmdline_user_args()
 for i in range(8): await process_frame
 assert(g.running and g.paused and g.stats.daily_streak == 7 and g.distance == 282.0 and g.action.text == "KEEP RUN" and args[2] in g.message.text)
 print("STATUS ", g.action.text, " / ", g.message.text.replace("\n", " / "))
 quit(0 if root.get_viewport().get_texture().get_image().save_png(args[0]) == OK else 1)
