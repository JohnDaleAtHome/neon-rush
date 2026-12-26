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
 assert(g.apply_stats_data({"records":{"normal":{"best":840}},"history":[],"totals":{"runs":30,"distance":5000,"treats":120},"totals_scope":"Legacy totals + new engine attempts"}))
 g.open_stats()
 for i in range(6): await process_frame
 var scroll := g.popup_stack.back().get_child(0) as ScrollContainer
 var list := scroll.get_child(0) as VBoxContainer
 var csv := list.find_children("*", "Button", true, false).filter(func(c): return c.text == "EXPORT CSV")[0] as Button
 var labels := list.get_children().filter(func(c): return c is Label)
 var note: Label = labels.filter(func(c): return c.text.begins_with("JSON:"))[0]
 var history: Label = labels.filter(func(c): return c.text.begins_with("No saved runs") or c.text.begins_with("No individual runs"))[0]
 assert(("No individual runs saved." if after else "No attempts yet.") in note.text)
 assert(("Check the overview for your records and totals." if after else "No saved runs yet.") in history.text)
 assert(labels.any(func(c): return "30 recorded attempts" in c.text) and labels.any(func(c): return "840 pts" in c.text))
 if args[1] == "landscape":
  csv.pressed.emit()
  for i in range(5): await process_frame
  var status: Label = list.get_child(csv.get_parent().get_index() + 1)
  assert(("No individual runs saved." if after else "No recorded attempts yet.") in status.text)
  assert(FileAccess.get_file_as_string(OS.get_user_data_dir().path_join("neon-rush-stats.csv")).split("\n", false).size() == 1)
 scroll.scroll_vertical = int(scroll.get_v_scroll_bar().max_value)
 for i in range(5): await process_frame
 assert(scroll.get_global_rect().encloses(history.get_global_rect()))
 print("Legacy export: ", note.text.replace("\n", " | "), " / ", history.text)
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2159-legacy-export-empty-%s-%s.png" % [args[0],args[1]]) == OK)
 quit()
