extends SceneTree
# Frame the export controls in This Browser Stats.
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.gold_unlocked = false
 g.history.clear()
 g.stats.daily = {"best": 750, "distance": 350, "treats": 24, "seconds": 48, "runs": 9}
 g.stats["daily_last_date"] = g.date_days_ago(3)
 g.stats["daily_streak"] = 4
 g.open_stats()
 for i in range(4): await process_frame
 var sc = g.popup_stack.back().get_child(0) as ScrollContainer
 sc.scroll_vertical = int(sc.get_v_scroll_bar().max_value) - int(sc.get_v_scroll_bar().page) - 24
 for i in range(4): await process_frame
 await RenderingServer.frame_post_draw
 var img = root.get_viewport().get_texture().get_image()
 print("EXPORT FORMAT STATS scroll=", sc.scroll_vertical)
 quit(0 if img != null and img.save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
