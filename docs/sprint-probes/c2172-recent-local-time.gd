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
 var today: String = g.daily_date()
 var yesterday: String = g.date_days_ago(1)
 g.totals = {"runs":4,"distance":492,"treats":20,"seconds":180}
 for stamp in [today + "T09:20:14", today + "T08:57:07", yesterday + "T23:30:59", yesterday + "T22:40:00Z"]:
  g.history.append({"mode":"normal","score":250,"distance":123,"treats":5,"seconds":45,"completed_at":stamp})
 var csv_before: String = g.stats_csv()
 g.open_stats()
 for i in range(8): await process_frame
 var list := g.popup_stack.back().get_child(0).get_child(0) as VBoxContainer
 var label := list.get_children().filter(func(c): return c is Label and c.text.begins_with("RECENT RUNS"))[0] as Label
 var rows := label.text.split("\n")
 assert(rows[1].ends_with("today · 09:20" if after else "today"))
 assert(rows[2].ends_with("today · 08:57" if after else "today"))
 assert(rows[3].ends_with("yesterday · 23:30" if after else "yesterday"))
 assert(rows[4].ends_with("yesterday") and g.stats_csv() == csv_before)
 print("Recent local time: ", label.text.replace("\n", " / "))
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2172-recent-local-time-%s-%s.png" % [args[0], args[1]]) == OK)
 quit()
