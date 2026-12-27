extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.history = [{"mode":"story","score":1028,"distance":364,"treats":6,"seconds":30,"completed_at":"2026-11-01T02:00:00","level":2,"outcome":"level complete"},{"mode":"normal","score":10,"distance":5,"treats":0,"seconds":1,"completed_at":"date,quoted","outcome":"a \"quote\"\nand line"}]
 var original = g.history.duplicate(true)
 var csv = g.stats_csv()
 assert(csv.begins_with("mode,score,distance_m,treats,seconds,completed_at,story_level,outcome,gold\n"))
 assert("story,1028,364,6,30,2026-11-01T02:00:00,2,level complete,0\n" in csv)
 assert("normal,10,5,0,1,\"date,quoted\",,\"a \"\"quote\"\"\nand line\",0\n" in csv)
 assert(g.csv_cell("a\rb") == "\"a\rb\"")
 assert(g.csv_cell(0) == "0" and g.csv_cell("") == "")
 assert(g.history == original)
 # C2202: a gold run is named in the history row and the CSV.
 g.history = [{"mode":"normal","score":900,"distance":260,"treats":12,"seconds":95,"gold":true}]
 assert(g.stats_csv().split("\n")[1] == "normal,900,260,12,95,,,,1", g.stats_csv())
 assert(not g.history_run_metrics(g.history[0]).contains("GOLD"), "the gold tag rides the tag line, not the metrics")
 assert(not g.history_run_metrics({"mode":"normal","score":1,"distance":1,"treats":0,"seconds":1}).contains("GOLD"))
 g.history = []
 assert(g.stats_csv().split("\n").size() == 2)
 g.open_stats()
 await process_frame
 var sc = g.popup_stack.back().get_child(0) as ScrollContainer
 var row: HBoxContainer
 for child in sc.get_child(0).get_children():
  if child is HBoxContainer and child.get_child(0) is Button and child.get_child(0).text == "EXPORT JSON":
   row = child
 assert(row != null and row.get_child(1).text == "EXPORT CSV")
 var export_note: Label = row.get_parent().get_child(row.get_index() - 1)
 assert(export_note.text.contains("No attempts yet") and export_note.text.contains("Column headers only"))
 assert(export_note.text.contains("Neither restores your Story save or settings."))
 for size in [Vector2i(320,568), Vector2i(844,390)]:
  root.size = size
  await process_frame
  await process_frame
  var left: Button = row.get_child(0)
  var right: Button = row.get_child(1)
  assert(absf(left.size.x - right.size.x) <= 1 and left.size.y >= 44 and right.size.y >= 44)
  assert(absf(right.get_rect().end.x - row.size.x) <= 1 and not sc.get_h_scroll_bar().visible)
 var data := OS.get_user_data_dir()
 assert(data.contains("neon-rush-test-"), "Use tools/run_tests.py for isolated user data")
 var csv_path := data.path_join("neon-rush-stats.csv")
 assert(DirAccess.make_dir_absolute(csv_path) == OK)
 var status: Label = row.get_parent().get_child(row.get_index() + 1)
 row.get_child(1).pressed.emit()
 assert(status.text.begins_with("CSV export failed. No new file saved.") and status.get_theme_color("font_color") == NeonHudTheme.ACCENT)
 assert(status.text.contains("free space and write access") and status.text.ends_with("then retry."))
 assert(DirAccess.remove_absolute(csv_path) == OK)
 row.get_child(1).pressed.emit()
 assert(status.text.contains("The CSV has only column headers."))
 assert(FileAccess.get_file_as_string(csv_path).split("\n", false).size() == 1)
 row.get_child(0).pressed.emit()
 assert(status.text.ends_with("No recorded attempts included."))
 g.history = [original[0]]
 row.get_child(1).pressed.emit()
 assert(status.text.ends_with("1 recorded attempt included."))
 assert(FileAccess.get_file_as_string(csv_path).split("\n", false).size() == 2)
 var attempts := []
 for n in range(23, 0, -1):
  attempts.append({"mode":"normal","score":n,"distance":100,"treats":0,"seconds":10})
 assert(g.apply_stats_data({"records":{},"history":attempts}))
 row.get_child(1).pressed.emit()
 assert(status.text == "Saved neon-rush-stats.csv in the game data folder.\n20 recorded attempts included." and status.get_theme_color("font_color") == NeonHudTheme.TEXT_MAIN)
 var exported_csv = FileAccess.get_file_as_string(csv_path).split("\n", false)
 assert(exported_csv.size() == 21 and exported_csv[1].begins_with("normal,23,") and exported_csv[-1].begins_with("normal,4,"))
 # If the native writer cannot prepare a replacement, show failure without
 # overwriting the last good export. Retrying after the failure can replace it.
 var last_good := FileAccess.get_file_as_string(csv_path)
 assert(DirAccess.make_dir_absolute(csv_path + ".pending") == OK)
 g.history = []
 row.get_child(1).pressed.emit()
 assert(status.text.begins_with("CSV export failed. No new file saved."), status.text)
 assert(FileAccess.get_file_as_string(csv_path) == last_good, "a failed export must leave the last good copy intact")
 assert(DirAccess.remove_absolute(csv_path + ".pending") == OK)
 row.get_child(1).pressed.emit()
 assert(status.text.contains("The CSV has only column headers."))
 assert(FileAccess.get_file_as_string(csv_path).split("\n", false).size() == 1)
 assert(g.apply_stats_data({"records":{},"history":attempts}))
 row.get_child(0).pressed.emit()
 var exported_json: Dictionary = JSON.parse_string(FileAccess.get_file_as_string(data.path_join("neon-rush-stats.json")))
 assert(exported_json.has("records") and exported_json.has("totals") and exported_json.history.size() == 20)
 assert(int(exported_json.history.front().score) == 23 and int(exported_json.history.back().score) == 4)
 assert(not exported_json.has("journey") and not exported_json.has("options"))
 assert(status.text == "Saved neon-rush-stats.json in the game data folder.\n20 recorded attempts included." and status.get_theme_color("font_color") == NeonHudTheme.TEXT_MAIN)
 # A keyboard user can activate an export at the bottom of the viewport.
 # Reveal the new result by scrolling, without moving focus from retry.
 g.open_stats(true)
 for i in range(4): await process_frame
 var active_scroll := g.popup_stack.back().get_child(0) as ScrollContainer
 var active_list := active_scroll.get_child(0) as VBoxContainer
 var export_button := root.gui_get_focus_owner() as Button
 assert(export_button != null and export_button.text == "EXPORT JSON")
 var active_row := export_button.get_parent() as HBoxContainer
 var active_status := active_list.get_child(active_row.get_index() + 1) as Label
 active_scroll.scroll_vertical += ceili(active_row.get_global_rect().end.y - active_scroll.get_global_rect().end.y) + 6
 await process_frame
 await process_frame
 var initial_offset := active_scroll.scroll_vertical
 assert(active_scroll.get_global_rect().encloses(active_row.get_global_rect()))
 export_button.pressed.emit()
 for i in range(4): await process_frame
 assert(active_scroll.scroll_vertical > initial_offset and export_button.has_focus())
 assert(active_scroll.get_global_rect().encloses(active_row.get_global_rect().merge(active_status.get_global_rect())))
 var visible_offset := active_scroll.scroll_vertical
 export_button.pressed.emit()
 for i in range(4): await process_frame
 assert(active_scroll.scroll_vertical == visible_offset, "Do not scroll again when the result is already visible")
 assert("your latest 20 recorded attempts" in preview_text(g))
 g.history = [original[0]]
 g.open_stats()
 await process_frame
 assert("1 recorded attempt." in preview_text(g))
 g.history = original
 g.open_stats()
 await process_frame
 assert("2 recorded attempts." in preview_text(g))
 assert(g.apply_stats_data({"records":{},"history":[],"totals":{"runs":30,"distance":5000}}))
 g.open_stats()
 await process_frame
 assert("No individual runs saved." in preview_text(g) and "No attempts yet." not in preview_text(g))
 print("PASS CSV story level/outcome, additive columns, numeric/empty cells, comma/quote/newline escaping and no mutation")
 quit()

func preview_text(g) -> String:
 var list = g.popup_stack.back().get_child(0).get_child(0)
 for child in list.get_children():
  if child is Label and child.text.begins_with("JSON:"): return child.text
 return ""
