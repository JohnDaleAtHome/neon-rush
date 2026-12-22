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
 g.stats["daily_last_date"] = g.daily_date()
 g.stats["daily_streak"] = 7
 g.stats["daily"] = {"best": 1000}
 g.start_level()
 g.rng.seed = hash(g.date_days_ago(1)) & 0x7fffffff
 assert(g.rng.seed != g.daily_seed())
 g.score = 810
 g.elapsed = 44.0
 g.distance = 282.0
 g.collected = 5
 g.shield = true
 g.update_hud()
 g.toggle_pause()
 var args := OS.get_cmdline_user_args()
 for i in range(8): await process_frame
 assert(g.running and g.paused and g.stats.daily_streak == 7 and args[2] in g.message.text and "Today's clear is kept." in g.message.text)
 print("STATUS ", g.action.text, " / ", g.message.text.replace("\n", " / "))
 quit(0 if root.get_viewport().get_texture().get_image().save_png(args[0]) == OK else 1)
