extends SceneTree

func _init(): call_deferred("run")

func button_named(list: VBoxContainer, caption: String) -> Button:
 for child in list.get_children():
  if child is Button and child.text == caption: return child
 return null

func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.history = [{"mode":"normal","score":870,"distance":252,"treats":9,"seconds":70}]
 g.open_stats()
 await process_frame
 await process_frame
 var scroll := g.popup_stack.back().get_child(0) as ScrollContainer
 var list := scroll.get_child(0) as VBoxContainer
 var close := button_named(list, "CLOSE")
 var jump := button_named(list, "VIEW FULL RUN HISTORY")
 var overview := button_named(list, "BACK TO STATS OVERVIEW")
 var footer := button_named(list, "BACK TO TOP")
 assert(close.has_focus() and scroll.scroll_vertical == 0)
 assert(overview != null and footer != null)
 assert(button_named(list, "VIEW MODE RECORDS") == null, "no records shortcut for an empty records section")
 for button in [overview, footer]:
  jump.pressed.emit()
  await process_frame
  await process_frame
  var filter := root.gui_get_focus_owner() as OptionButton
  assert(filter != null and filter.text == "History: all modes")
  # C2044: a "RUN HISTORY" heading now sits between the overview shortcut and
  # the filter/sort controls, so they read as belonging to the list below.
  var heading: Label = null
  for child in list.get_children():
   if child is Label and str(child.text) == "RUN HISTORY": heading = child
  assert(heading != null and overview.get_index() < heading.get_index() and heading.get_index() < filter.get_index(), "the RUN HISTORY heading sits above the filters")
  var bar := scroll.get_v_scroll_bar()
  var expected := mini(int(overview.position.y), int(bar.max_value - bar.page))
  assert(absi(scroll.scroll_vertical - expected) <= 1, "History jump keeps the overview shortcut visible")
  assert(overview.get_global_rect().intersection(scroll.get_global_rect()).size.y >= overview.size.y - 1.0)
  button.pressed.emit()
  await process_frame
  assert(close.has_focus() and scroll.scroll_vertical == 0)
 g.popup_stack.back().free()
 g.stats["normal"] = {"best":870,"distance":252,"treats":9,"seconds":70,"runs":1}
 g.open_stats()
 await process_frame
 await process_frame
 scroll = g.popup_stack.back().get_child(0) as ScrollContainer
 list = scroll.get_child(0) as VBoxContainer
 var records_jump := button_named(list, "VIEW MODE RECORDS")
 assert(records_jump != null and records_jump.get_index() < button_named(list, "VIEW FULL RUN HISTORY").get_index())
 records_jump.pressed.emit()
 await process_frame
 var record_heading := root.gui_get_focus_owner() as Label
 assert(record_heading != null and record_heading.text == "MODE RECORDS" and scroll.scroll_vertical > 0)
 assert(scroll.get_global_rect().encloses(record_heading.get_global_rect()))
 assert("Best score: 870 pts" in list.get_child(record_heading.get_index() + 1).text)
 # C2204: a long list kept its pixel offset across a new sort or filter, so the
 # view landed in the middle of a differently ordered set. It returns to the top.
 g.popup_stack.back().free()
 var long_rows: Array = []
 for i in range(20):
  long_rows.append({"mode":"normal","score":100 + i * 37,"distance":40 + i * 11,"treats":i % 9,"seconds":60 + i * 3,"completed_at":"2026-12-2%dT08:0%d:00" % [1 + i % 9, i % 10]})
 g.history = long_rows
 g.stats["normal"] = {"best":803,"distance":249,"treats":8,"seconds":117,"runs":20}
 g.open_stats()
 await process_frame
 await process_frame
 scroll = g.popup_stack.back().get_child(0) as ScrollContainer
 list = scroll.get_child(0) as VBoxContainer
 button_named(list, "VIEW FULL RUN HISTORY").pressed.emit()
 await process_frame
 await process_frame
 var sort_picker: OptionButton = null
 var mode_picker: OptionButton = null
 var show_all: CheckButton = null
 var run_heading: Label = null
 for child in list.get_children():
  if child is OptionButton and str(child.text).begins_with("History:"): mode_picker = child
  elif child is OptionButton and str(child.text) == "Newest": sort_picker = child
  elif child is CheckButton: show_all = child
  elif child is Label and str(child.text) == "RUN HISTORY": run_heading = child
 assert(sort_picker != null and mode_picker != null and show_all != null and run_heading != null)
 show_all.button_pressed = true
 await process_frame
 await process_frame
 var top_of_list := int(run_heading.position.y) - 53
 scroll.scroll_vertical = int(scroll.get_v_scroll_bar().max_value)
 await process_frame
 assert(scroll.scroll_vertical > top_of_list + 200, "the long list scrolls past its top")
 sort_picker.select(1)
 sort_picker.item_selected.emit(1)
 await process_frame
 await process_frame
 assert(absi(scroll.scroll_vertical - top_of_list) <= 1, "a new sort returns the list to its top")
 scroll.scroll_vertical = int(scroll.get_v_scroll_bar().max_value)
 await process_frame
 mode_picker.select(3)
 mode_picker.item_selected.emit(3)
 await process_frame
 await process_frame
 assert(absi(scroll.scroll_vertical - top_of_list) <= 1, "a new mode filter returns the list to its top")
 g.queue_free()
 await process_frame
 print("PASS run history can return to the stats overview from its start or footer without losing keyboard focus")
 quit()
