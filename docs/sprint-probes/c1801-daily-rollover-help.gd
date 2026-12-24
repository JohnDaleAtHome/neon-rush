extends SceneTree
func _init(): call_deferred("run")
func run() -> void:
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 var args := OS.get_cmdline_user_args()
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = false
 g.options.light = true
 g.stats.erase("daily")
 g.stats.erase("daily_last_date")
 g.stats.erase("daily_streak")
 g.mode = "daily"
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.rng.seed = hash(g.date_days_ago(1)) & 0x7fffffff
 assert(g.rng.seed != g.daily_seed())
 g.distance = g.DAILY_GOAL - 0.05
 g._process(0.025)
 assert(not g.running and g.stats.daily_last_date == g.daily_date() and g.stats.daily_streak == 1)
 assert("Cleared on the prior route." in g.message.text and "Next run uses today's new route." in g.message.text)
 assert(g.action.text == "REPLAY DAILY")
 g.on_action()
 assert(g.running and g.rng.seed == g.daily_seed() and g.stats.daily_streak == 1)
 var list = load("res://scripts/visuals/how_to_play.gd").open(g)
 for i in range(8): await process_frame
 var sc := list.get_parent() as ScrollContainer
 var body := list.get_child(11) as Label
 assert(list.get_child(10).text == "MODES AND GOALS")
 var hint := body.text.split("\n")[-1]
 assert(("the clear counts for the new day" in hint) == (args[1] == "after"))
 sc.scroll_vertical = maxi(0, int(body.position.y + body.size.y) - (490 if args[0].contains("844x390") else 448))
 for i in range(7): await process_frame
 assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 print("VERIFIED the old route first clear after rollover counts today; next attempt starts today’s route as a replay")
 quit()
