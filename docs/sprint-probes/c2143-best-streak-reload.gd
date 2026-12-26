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
 g.stats.daily = {"best":3450,"distance":300,"treats":15,"seconds":58,"runs":9,"best_streak":9}
 g.stats.daily_last_date = g.date_days_ago(1)
 g.stats.daily_streak = 4
 g.save_stats()
 var disk := FileAccess.get_file_as_string("user://stats.json")
 assert(int(JSON.parse_string(disk).records.daily.best_streak) == 9)
 g.queue_free()
 await process_frame
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 assert(int(g.stats.daily.get("best_streak", 0)) == (9 if after else 0))
 assert(g.stats.daily_streak == 4 and g.stats.daily.best == 3450)
 assert(FileAccess.get_file_as_string("user://stats.json") == disk)
 print("Streak reload: on disk=9, loaded=", g.stats.daily.get("best_streak", 0), ", current=", g.stats.daily_streak, ", score=", g.stats.daily.best)
 g.open_stats()
 for i in range(5): await process_frame
 var scroll := g.popup_stack.back().get_child(0) as ScrollContainer
 var list := scroll.get_child(0) as VBoxContainer
 var block := list.get_children().filter(func(c): return c is Label and "Current streak: 4 days" in c.text)[0] as Label
 assert(("Longest streak: 9 days" in block.text) == after)
 scroll.scroll_vertical = int(block.position.y)
 for i in range(4): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2143-best-streak-reload-%s-%s.png" % [args[0], args[1]]) == OK)
 quit()
