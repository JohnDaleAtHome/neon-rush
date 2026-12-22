extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false
 assert(g.apply_stats_data({"records":{"daily":{"best":0,"distance":0,"treats":0,"seconds":0,"runs":0}},"history":[]}))
 g.options.light = true
 g.options.motion = false
 g.options.motion_system = false
 g.options.buttons = false
 g.stats["daily_last_date"] = g.date_days_ago(1)
 g.stats["daily_streak"] = 4
 g.refresh_mode_bests()
 var idx: int = g.mode_names.find("daily")
 g.mode_select.select(idx)
 g.mode_select.item_selected.emit(idx)
 g.start_level()
 g.rng.seed = hash(g.date_days_ago(1)) & 0x7fffffff
 assert(g.rng.seed != g.daily_seed())
 g.distance = 150.0
 g.score = 0
 g.path_half_announced = false
 g.dist_mark = 1
 g.spawn_time = 999.0
 g.banner_time = 0.001
 g.pickup_feedback_time = 0.0
 g._process(0.002)
 for i in range(8): await process_frame
 assert(g.running and g.message.text == "" and g.stats.daily_streak == 4 and g.path_half_announced)
 assert(g.status_label.text == OS.get_cmdline_user_args()[2] and g.progress_label.text.begins_with("PRIOR DAILY"))
 print("HELP ", g.status_label.text, " | ", g.progress_label.text, " | ", g.panel.get_global_rect().end.x, " of ", root.get_visible_rect().size.x, " ", g.hud.text.replace("\n", " / "))
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
