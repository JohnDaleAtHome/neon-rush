extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var after := args[0] == "after"
 var tying := args[1] == "portrait"
 var streak := 8 if tying else 9
 var target := streak + 1
 var expected := ("Clear today to match your 9-day record." if tying else "Clear today for a new 10-day record.") if after else "Clear today to reach day %d." % target
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.stats.daily = {"best":3450,"distance":300,"treats":15,"seconds":58,"runs":12,"best_streak":9}
 g.stats.daily_last_date = g.date_days_ago(1)
 g.stats.daily_streak = streak
 g.save_stats()
 var saved := FileAccess.get_file_as_string("user://stats.json")
 g.open_stats()
 for i in range(5): await process_frame
 var scroll := g.popup_stack.back().get_child(0) as ScrollContainer
 var list := scroll.get_child(0) as VBoxContainer
 var block := list.get_children().filter(func(c): return c is Label and "Current streak:" in c.text)[0] as Label
 assert(expected in block.text and "Current streak: %d days" % streak in block.text)
 assert(g.stats.daily_streak == streak and FileAccess.get_file_as_string("user://stats.json") == saved)
 var label_offset := block.text.substr(0, block.text.find("DAILY\n")).count("\n")
 scroll.scroll_vertical = int(block.position.y + block.get_line_height() * label_offset)
 for i in range(5): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2171-daily-record-goal-%s-%s.png" % [args[0], args[1]]) == OK)
 g.popup_stack.back().queue_free()
 await process_frame
 g.mode = "daily"
 g.start_level()
 g.spawn_time = 999.0
 g.distance = g.DAILY_GOAL - 0.05
 g._process(0.025)
 assert(not g.running and g.stats.daily_streak == target and g.stats.daily.best_streak == target)
 assert(g.message.text.contains("new streak record!") == not tying)
 print("Daily record goal: ", expected, " Verified streak after clear: ", target)
 quit()
