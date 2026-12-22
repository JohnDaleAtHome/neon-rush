extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false
 assert(g.apply_stats_data({"records":{"daily":{"best":0,"distance":209,"treats":4,"seconds":25,"runs":4}},"history":[]}))
 g.options.light = true
 g.options.motion = false
 g.options.motion_system = false
 g.options.buttons = false
 g.stats["daily_last_date"] = g.daily_date()
 g.stats["daily_streak"] = 13
 g.refresh_mode_bests()
 var idx: int = g.mode_names.find("daily")
 g.mode_select.select(idx)
 g.mode_select.item_selected.emit(idx)
 g.start_level()
 g.rng.seed = hash(g.date_days_ago(1)) & 0x7fffffff
 assert(g.rng.seed != g.daily_seed())
 g.distance = g.DAILY_GOAL - 0.05
 g.score = 0.0
 g.elapsed = 40.0
 g.guard = 99.0
 g.spawn_time = 999.0
 g._process(0.025)
 for i in range(8): await process_frame
 assert(not g.running and "DAILY REPLAY COMPLETE" in g.message.text and OS.get_cmdline_user_args()[2] in g.message.text and g.stats.daily_streak == 13)
 print("HELP ", g.panel.get_global_rect().end.x, " of ", root.get_visible_rect().size.x, " ", g.message.text.replace("\n", " / "))
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
