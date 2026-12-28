extends SceneTree
func _init():call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate();root.add_child(g);await process_frame;g.set_process(false)
 g.mode="normal";g.start_level();g.set_storage_warning();await process_frame
 assert(g.popup_stack.is_empty(),"Do not interrupt live movement")
 assert(not g.storage_notice_shown)
 g.toggle_pause();await process_frame
 assert(g.popup_stack.size()==1 and g.storage_notice_shown)
 var notice=g.popup_stack[0]
 assert(g.storage_warning.begins_with("Some data could not be saved."))
 assert(g.storage_warning.contains("This Browser Stats"))
 assert(g.storage_warning.contains("EXPORT JSON for records or EXPORT CSV for recent runs"))
 assert(g.storage_warning.contains("Neither restores your journey or settings."))
 var warning_list: VBoxContainer = notice.get_child(0).get_child(0)
 var action := warning_list.get_node("OpenStatsFromSaveWarning") as Button
 assert(action.text == "OPEN THIS BROWSER STATS" and action.custom_minimum_size.y >= 44)
 assert(action.has_focus() and warning_list.get_child(-1).text == "CLOSE")
 var state = [g.running, g.paused, g.elapsed, g.level]
 var recent: Array = []
 var records := {}
 for mode in ["easy", "normal", "hard", "chase", "mission", "daily"]:
  records[mode] = {"best":1050,"distance":320,"runs":2}
  for _attempt in range(2):
   recent.append({"mode": mode, "score": 1050, "distance": 320, "treats": 18, "seconds": 26, "outcome": "discarded"})
 assert(g.apply_stats_data({"records": records, "history": recent}))
 for down in [true, false]:
  var enter := InputEventKey.new()
  enter.keycode = KEY_ENTER
  enter.pressed = down
  root.push_input(enter)
 await process_frame;await process_frame
 assert(g.popup_stack.size() == 2 and g.popup_stack[0] == notice)
 var stats_list = g.popup_stack.back().get_child(0).get_child(0)
 assert(stats_list.get_child(0).text == "THIS BROWSER STATS")
 var export_labels: Array[String] = []
 for row in stats_list.get_children():
  if row is HBoxContainer:
   for button in row.get_children():
    if button is Button and button.text.begins_with("EXPORT "): export_labels.append(button.text)
 assert(export_labels == ["EXPORT JSON", "EXPORT CSV"], "Save warning must match the buttons it sends the player to")
 var scroll: ScrollContainer = stats_list.get_parent()
 var focused := root.gui_get_focus_owner() as Button
 assert(focused != null and focused.text == "EXPORT JSON")
 assert(scroll.scroll_vertical > 0 and focused.get_global_rect().intersection(scroll.get_global_rect()).size.y >= focused.size.y - 1.0)
 assert(not FileAccess.file_exists("user://neon-rush-stats.json"), "Opening the export controls must not export automatically")
 assert([g.running, g.paused, g.elapsed, g.level] == state)
 var overview := stats_list.get_children().filter(func(child): return child is Button and child.text == "BACK TO STATS OVERVIEW")[0] as Button
 overview.pressed.emit()
 await process_frame
 assert(stats_list.get_child(1).has_focus() and scroll.scroll_vertical == 0)
 stats_list.get_child(1).pressed.emit();await process_frame;await process_frame
 assert(g.popup_stack == [notice] and action.has_focus())
 warning_list.get_child(-1).pressed.emit();await process_frame;await process_frame
 g.set_storage_warning();await process_frame
 assert(g.popup_stack.is_empty(),"Notice only once per session")
 g.open_settings();await process_frame
 for label in get_nodes_in_group("storage_warning_labels"):
  assert(label.text==g.STORAGE_CAUTION and label.visible)
 g.popup_stack[0].queue_free();await process_frame;await process_frame
 g.storage_warning="";g.open_stats();await process_frame
 var labels=get_nodes_in_group("storage_warning_labels")
 assert(labels.size()==1 and not labels[0].visible)
 g.set_storage_warning()
 assert(labels[0].visible and labels[0].text==g.STORAGE_CAUTION)
 assert(g.popup_stack.size()==1,"No stacked warning over an existing panel")
 g.popup_stack[0].queue_free();await process_frame
 # Only run this destructive path fixture under the runner's disposable user data.
 var data = OS.get_user_data_dir()
 assert(data.contains("neon-rush-test-"), "Use tools/run_tests.py for isolated user data")
 for entry in [["options","save_options"],["journey","save_checkpoint"],["stats","save_stats"]]:
  var path = data.path_join(entry[0]+".json")
  var original = FileAccess.get_file_as_string(path) if FileAccess.file_exists(path) else ""
  if FileAccess.file_exists(path): assert(DirAccess.remove_absolute(path)==OK)
  assert(DirAccess.make_dir_absolute(path)==OK)
  g.storage_warning = ""
  g.call(entry[1])
  assert(g.storage_warning == g.STORAGE_CAUTION, entry[0]+" open failure needs caution")
  assert(DirAccess.remove_absolute(path)==OK)
  if original != "":
   var restored=FileAccess.open(path,FileAccess.WRITE)
   assert(restored != null)
   restored.store_string(original)
   restored.close()
  g.storage_warning = ""
  g.call(entry[1])
  assert(g.storage_warning == "", entry[0]+" successful write must not warn")
  assert(FileAccess.file_exists(path))
 # C2376: a transient failure must not pin the caution for the rest of the session.
 g.set_storage_warning("journey")
 assert(g.storage_warning == g.STORAGE_CAUTION)
 g.report_save("journey", true)
 assert(g.storage_warning == "", "A later successful save of the same store lifts the caution")
 g.set_storage_warning("journey");g.set_storage_warning("stats")
 g.report_save("journey", true)
 assert(g.storage_warning == g.STORAGE_CAUTION, "A store that is still failing keeps the caution up")
 g.report_save("stats", true)
 assert(g.storage_warning == "", "The caution lifts only once every failing store has recovered")
 var jpath = data.path_join("journey.json")
 if FileAccess.file_exists(jpath): assert(DirAccess.remove_absolute(jpath)==OK)
 assert(DirAccess.make_dir_absolute(jpath)==OK)
 g.save_checkpoint()
 assert(g.storage_warning == g.STORAGE_CAUTION, "A blocked journey write warns")
 assert(DirAccess.remove_absolute(jpath)==OK)
 g.save_checkpoint()
 assert(g.storage_warning == "", "The next good journey write lifts the caution")
 g.queue_free();await process_frame
 print("STORAGE_WARNING_OK live deferral, paused notice, once-only, dynamic panels, accurate backup limits, isolated native write failures, recovery after a transient failure")
 quit()
