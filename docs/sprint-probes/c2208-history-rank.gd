extends SceneTree
func _init(): call_deferred("run")
func button_named(list: VBoxContainer, caption: String) -> Button:
 for child in list.get_children():
  if child is Button and child.text == caption: return child
 return null
func run():
 var args := OS.get_cmdline_user_args()
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 var rows: Array = []
 for i in range(8):
  rows.append({"mode":"normal","score":100 + i * 211,"distance":60 + i * 33,"treats":2 + i,"seconds":40 + i * 9,"completed_at":"2026-12-2%dT08:0%d:00" % [1 + i % 9, i % 10]})
 g.history = rows
 g.stats["normal"] = {"best":1577,"distance":291,"treats":9,"seconds":103,"runs":8}
 g.open_stats()
 await process_frame
 await process_frame
 var scroll := g.popup_stack.back().get_child(0) as ScrollContainer
 var list := scroll.get_child(0) as VBoxContainer
 button_named(list, "VIEW FULL RUN HISTORY").pressed.emit()
 await process_frame
 await process_frame
 var order: OptionButton = null
 for child in list.get_children():
  if child is OptionButton and str(child.text) == "Newest": order = child
 assert(order != null)
 order.select(1)
 order.item_selected.emit(1)
 await process_frame
 await process_frame
 var label: Label = null
 for child in list.get_children():
  if child is Label and str(child.text).begins_with("Showing"): label = child
 print("ROWS:\n" + label.text)
 scroll.scroll_vertical = int(label.position.y) - 120
 for i in range(3): await process_frame
 await RenderingServer.frame_post_draw
 var path := "/downloads/c2208-rank-%s.png" % args[0]
 assert(root.get_texture().get_image().save_png(path) == OK)
 print("SHOT %s" % path)
 quit()
