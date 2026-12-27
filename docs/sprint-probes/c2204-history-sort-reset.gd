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
 var rows: Array = []
 for i in range(20):
  rows.append({"mode":"normal","score":100 + i * 37,"distance":40 + i * 11,"treats":i % 9,"seconds":60 + i * 3,"completed_at":"2026-12-2%dT08:0%d:00" % [1 + i % 9, i % 10]})
 g.history = rows
 g.stats["normal"] = {"best":803,"distance":249,"treats":8,"seconds":117,"runs":20}
 g.open_stats()
 await process_frame
 await process_frame
 var scroll := g.popup_stack.back().get_child(0) as ScrollContainer
 var list := scroll.get_child(0) as VBoxContainer
 button_named(list, "VIEW FULL RUN HISTORY").pressed.emit()
 await process_frame
 await process_frame
 var filter: OptionButton = null
 var order: OptionButton = null
 var limit: CheckButton = null
 var heading: Label = null
 for child in list.get_children():
  if child is OptionButton and str(child.text).begins_with("History:"): filter = child
  elif child is OptionButton and str(child.text) in ["Newest","Score","Distance","Treats","Time"]: order = child
  elif child is CheckButton: limit = child
  elif child is Label and str(child.text) == "RUN HISTORY": heading = child
 assert(filter != null and order != null and limit != null and heading != null, "history controls found")
 print("HEADING y=%d" % int(heading.position.y))
 limit.button_pressed = true
 await process_frame
 await process_frame
 var bar := scroll.get_v_scroll_bar()
 print("SHOWALL max=%.0f page=%.0f scroll=%d" % [bar.max_value, bar.page, scroll.scroll_vertical])
 scroll.scroll_vertical = int(bar.max_value)
 await process_frame
 print("BOTTOM scroll=%d (heading y=%d)" % [scroll.scroll_vertical, int(heading.position.y)])
 order.select(1)
 order.item_selected.emit(1)
 await process_frame
 await process_frame
 print("AFTER SORT scroll=%d first_row_screen_y=%d" % [scroll.scroll_vertical, int(heading.get_global_rect().position.y - scroll.get_global_rect().position.y)])
 scroll.scroll_vertical = int(scroll.get_v_scroll_bar().max_value)
 await process_frame
 filter.select(3)
 filter.item_selected.emit(3)
 for i in range(4):
  await process_frame
  print("AFTER FILTER frame%d scroll=%d heading_y=%d" % [i, scroll.scroll_vertical, int(heading.get_global_rect().position.y - scroll.get_global_rect().position.y)])
 g.queue_free()
 quit()
