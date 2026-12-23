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
 var prior: String = g.date_days_ago(1)
 var streak := 1 if args[2] == "buttons" else 7
 g.stats["daily_last_date"] = prior
 g.stats["daily_streak"] = streak
 g.start_level()
 g.set_process(false)
 var expected := "Clear 300m for a 2-day streak." if streak == 1 else "300m makes it 8 days in a row."
 if args[1] == "after": expected = "Clear again: 300m for streak day %d." % (streak + 1)
 assert(g.message.text.begins_with(expected + "\n"), g.message.text)
 for i in range(8): await process_frame
 assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 assert(g.stats.daily_last_date == prior and g.rng.seed == g.daily_seed())
 assert(g.stats.daily_streak == streak and "300m to streak day %d" % (streak + 1) in g.hud.text)
 print("VERIFIED ", g.message.text.replace("\n", " | "), "; older clear and stored streak unchanged")
 quit()
