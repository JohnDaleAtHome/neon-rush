extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var after := args[0] == "after"
 var with_date := args[1] == "portrait"
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion = false
 var records := {"normal":{"best":840},"daily":{"best_streak":9}}
 if with_date:
  records["daily_last_date"] = g.date_days_ago(1)
  records["daily_streak"] = 8
 assert(g.apply_stats_data({"records":records,"history":[]}))
 g.save_stats()
 var saved := FileAccess.get_file_as_string("user://stats.json")
 var snapshot: Dictionary = g.stats.duplicate(true)
 g.open_stats()
 for i in range(5): await process_frame
 var scroll := g.popup_stack.back().get_child(0) as ScrollContainer
 var list := scroll.get_child(0) as VBoxContainer
 var jump: Button = list.get_children().filter(func(c): return c is Button and c.text == "VIEW MODE RECORDS")[0]
 jump.pressed.emit()
 for i in range(6): await process_frame
 assert(root.gui_get_focus_owner().text == "MODE RECORDS")
 var block: Label = list.get_children().filter(func(c): return c is Label and "Best score: 840 pts" in c.text)[0]
 if with_date:
  assert(("DAILY\nLast clear: yesterday" if after else "DAILY: No records yet\nLast clear: yesterday") in block.text, block.text)
  assert("Current streak: 8 days\nLongest streak: 9 days\nClear today to match your 9-day record." in block.text)
 elif after:
  assert("DAILY\nLongest streak: 9 days" in block.text and "Current streak:" not in block.text and "Last clear:" not in block.text)
 else:
  assert("No records yet: STORY, CHILL, RUSH, CHASE, MISSION, DAILY." in block.text and "Longest streak:" not in block.text)
 assert(g.stats == snapshot and FileAccess.get_file_as_string("user://stats.json") == saved and g.history.is_empty())
 print("Daily streak record: ", block.text.replace("\n", " / "))
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2177-daily-streak-only-record-%s-%s.png" % [args[0], args[1]]) == OK)
 quit()
