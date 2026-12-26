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
 g.stats.daily_last_date = g.date_days_ago(1)
 g.stats.daily_streak = 6
 hit_run(g, 140.0, 280.0, 18.0)
 assert(g.message.text.begins_with("DAILY NOT CLEARED"))
 g.start_level()
 g.spawn_time = 999.0
 g.score = 600.0
 g.elapsed = 35.0
 g.distance = g.DAILY_GOAL - 0.05
 g._process(0.025)
 assert(g.message.text.begins_with("DAILY RITUAL CLEARED") and int(g.stats.daily_streak) == 7)
 hit_run(g, 207.0, 414.0, 25.0)
 assert(g.message.text.begins_with("DAILY REPLAY ENDED") and int(g.stats.daily_streak) == 7)
 g.history.clear()
 g.load_stats()
 assert(g.history.size() == 3 and g.history[2].outcome.begins_with("A low block ended the run."))
 assert(g.history[0].outcome.begins_with("Daily replay · A low block ended the run.") == after)
 g.open_stats()
 for i in range(6): await process_frame
 var scroll := g.popup_stack.back().get_child(0) as ScrollContainer
 var list := scroll.get_child(0) as VBoxContainer
 var recent := list.get_children().filter(func(c): return c is Label and c.text.begins_with("RECENT RUNS"))[0] as Label
 print("Recent runs: ", recent.text.replace("\n", " / "))
 assert(recent.text.count("DAILY\u00a0REPLAY  ") == (1 if after else 0) and recent.text.count("DAILY  ") == (2 if after else 3))
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2145-daily-replay-hit-history-%s-%s.png" % [args[0],args[1]]) == OK)
 var jump := list.get_children().filter(func(c): return c is Button and c.text == "VIEW FULL RUN HISTORY")[0] as Button
 jump.pressed.emit()
 for i in range(6): await process_frame
 var clear := list.get_children().filter(func(c): return c is Button and c.text == "SHOW RUNS FROM ALL MODES")[0] as Button
 var history_label := list.get_child(clear.get_index() - 1) as Label
 assert(history_label.text.contains("Daily replay · A low block ended the run.") == after)
 assert(history_label.text.contains("Low block: JUMP or Space as it nears."))
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2145-daily-replay-hit-history-%s-%s-full.png" % [args[0],args[1]]) == OK)
 quit()

func hit_run(g, meters: float, points: float, seconds: float):
 g.start_level()
 g.spawn_time = 999.0
 g.distance = meters
 g.score = points
 g.elapsed = seconds
 g.shield = false
 g.guard = 0.0
 g.last_hit_kind = "low"
 g.hurt()
 assert(not g.running)
