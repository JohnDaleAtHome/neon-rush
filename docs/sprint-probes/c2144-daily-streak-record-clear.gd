extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var after := args[0] == "after"
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = true
 g.mode = "daily"
 g.stats.daily = {"runs":9,"best":3450,"distance":300,"best_streak":6}
 g.stats.daily_last_date = g.date_days_ago(1)
 g.stats.daily_streak = 6
 g.start_level()
 g.spawn_time = 999.0
 g.score = 600.0
 g.elapsed = 35.0
 g.distance = g.DAILY_GOAL - 0.05
 g._process(0.025)
 assert(int(g.stats.daily_streak) == 7 and int(g.stats.daily.best_streak) == 7 and g.action.text == "REPLAY DAILY")
 assert(("7 days in a row · new streak record!" in g.message.text) == after and "New route at local midnight." in g.message.text)
 print("Daily streak clear: ", g.message.text.replace("\n", " / "))
 for i in range(4): await process_frame
 assert(g.action.has_focus() and is_equal_approx(g.panel.modulate.a, 1.0))
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2144-daily-streak-record-clear-%s-%s.png" % [args[0],args[1]]) == OK)
 g.on_action()
 g.spawn_time = 999.0
 g.score = 600.0
 g.elapsed = 35.0
 g.distance = g.DAILY_GOAL - 0.05
 g._process(0.025)
 assert(int(g.stats.daily_streak) == 7 and int(g.stats.daily.best_streak) == 7 and not "new streak record" in g.message.text)
 quit()
