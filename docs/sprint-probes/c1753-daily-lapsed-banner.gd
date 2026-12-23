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
 g.options.buttons = args[2] == "buttons"
 g.mode = "daily"
 var prior: String = g.date_days_ago(2)
 g.stats["daily_last_date"] = prior
 g.stats["daily_streak"] = 4
 g.start_level()
 g.set_process(false)
 var expected := "Clear 300m to restart at streak day 1." if args[1] == "before" else "Missed a day. 300m starts a new streak."
 assert(g.message.text.begins_with(expected + "\n"), g.message.text)
 for i in range(8): await process_frame
 assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 assert(g.stats.daily_last_date == prior and g.rng.seed == g.daily_seed())
 assert(g.stats.daily_streak == 4 and "300m to streak day 1" in g.hud.text)
 print("VERIFIED ", g.message.text.replace("\n", " | "), "; older clear and stored streak unchanged")
 quit()
