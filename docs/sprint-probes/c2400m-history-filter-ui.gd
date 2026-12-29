extends SceneTree
# C2400m: the stats sheet's history filter is wired through an OptionButton. The
# logic has tests; this drives the UI path - pick a mode in the popup and check
# the RUN HISTORY list actually rebuilds to that mode only.
func _init(): call_deferred("run")
var g
func label_starting(root_node: Node, prefix: String) -> Label:
 for n in root_node.find_children("*", "Label", true, false):
  if n is Label and n.text.begins_with(prefix): return n
 return null
func rows_label(root_node: Node) -> Label:
 for n in root_node.find_children("*", "Label", true, false):
  if n is Label and n.text.begins_with("Showing "): return n
 return null
func option_starting(root_node: Node, prefix: String) -> OptionButton:
 for n in root_node.find_children("*", "OptionButton", true, false):
  if n is OptionButton and n.item_count > 0 and n.get_item_text(0).begins_with(prefix): return n
 return null
func run():
 g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(14): await process_frame
 g.options.sound = false; g.options.motion = false
 g.history = [
  {"mode":"chase","score":900,"distance":80,"treats":2,"seconds":30,"completed_at":"2026-12-29 10:00:00","outcome":"caught"},
  {"mode":"normal","score":400,"distance":120,"treats":3,"seconds":40,"completed_at":"2026-12-29 11:00:00","outcome":"hit"},
  {"mode":"chase","score":1200,"distance":95,"treats":4,"seconds":35,"completed_at":"2026-12-29 12:00:00","outcome":"caught"},
  {"mode":"daily","score":300,"distance":300,"treats":6,"seconds":42,"completed_at":"2026-12-29 13:00:00","outcome":"Daily cleared · 300m"}]
 g.open_stats()
 for i in range(8): await process_frame
 var popup: Node = g.popup_stack.back()
 var filter := option_starting(popup, "History:")
 var history := rows_label(popup)
 print("filter items: ", range(filter.item_count).map(func(i): return filter.get_item_text(i)))
 print("all rows: ", history.text.replace("\n", " | "))
 var chase_index := -1
 for i in range(filter.item_count):
  if filter.get_item_text(i).begins_with("CHASE"): chase_index = i
 filter.select(chase_index)
 filter.item_selected.emit(chase_index)
 for i in range(8): await process_frame
 var after := rows_label(g.popup_stack.back())
 print("chase only: ", after.text.replace("\n", " | "))
 var text := after.text
 print("only chase rows: ", (not "CLASSIC" in text and not "DAILY" in text) and text.count("CHASE") >= 2)
 print("done")
 quit()
