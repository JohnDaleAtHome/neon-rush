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
 g.queue_free()
 await process_frame
 print("PASS run history can return to the stats overview from its start or footer without losing keyboard focus")
 quit()
