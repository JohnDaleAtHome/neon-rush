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
 g.options.motion = false
 # The previous game's best-score key could exist without other mode metrics.
 assert(g.apply_stats_data({"records":{"normal":{"best":840},"hard":{"best":1028,"distance":364,"treats":6,"seconds":30,"runs":4}},"history":[],"totals":{"runs":4,"distance":1750,"treats":20,"seconds":113}}))
 g.save_stats()
 var saved := FileAccess.get_file_as_string("user://stats.json")
 var before: Dictionary = g.stats.duplicate(true)
 var csv: String = g.stats_csv()
 g.open_stats()
 for i in range(5): await process_frame
 var scroll := g.popup_stack.back().get_child(0) as ScrollContainer
 var list := scroll.get_child(0) as VBoxContainer
 var jump: Button = list.get_children().filter(func(c): return c is Button and c.text == "VIEW MODE RECORDS")[0]
 jump.pressed.emit()
 for i in range(6): await process_frame
 assert(root.gui_get_focus_owner().text == "MODE RECORDS")
 var block: Label = list.get_children().filter(func(c): return c is Label and "Best score: 840 pts" in c.text)[0]
 var classic := "CLASSIC\nBest score: 840 pts"
 if not after: classic += "\nLongest distance: 0m\nMost treats: 0\nLongest time: 0s\nRecorded attempts: 0"
 assert(classic + "\n\nRUSH\nBest score: 1,028 pts\nLongest distance: 364m\nMost treats: 6\nLongest time: 30s\nRecorded attempts: 4" in block.text, block.text)
 assert(g.stats == before and FileAccess.get_file_as_string("user://stats.json") == saved and g.stats_csv() == csv)
 print("Legacy record: ", classic.replace("\n", " / "), " ; full record, JSON, CSV and stored data unchanged.")
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2176-legacy-record-metrics-%s-%s.png" % [args[0], args[1]]) == OK)
 quit()
