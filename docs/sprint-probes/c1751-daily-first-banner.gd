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
 g.stats.erase("daily_last_date")
 g.stats.erase("daily_streak")
 g.start_level()
 g.set_process(false)
 var expected := "300m starts day 1. New route at midnight." if args[1] == "before" else "Daily route changes at local midnight."
 assert(g.message.text.begins_with(expected + "\n"), g.message.text)
 assert("300m to start a streak" in g.hud.text)
 for i in range(8): await process_frame
 assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 assert(not g.stats.has("daily_last_date") and g.rng.seed == g.daily_seed())
 print("VERIFIED ", g.message.text.replace("\n", " | "), "; same seed and no clear recorded")
 quit()
