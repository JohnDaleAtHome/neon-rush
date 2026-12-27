extends SceneTree

func _init(): call_deferred("run")

func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 # All Classic runs have tied scores and no dates (as on some legacy saves).
 # Distance identifies each run; stored order is most recent first.
 for i in range(20):
  g.history.append({"mode":"normal","score":2000 if i == 19 else 1000,"distance":200+i,"treats":5,"seconds":70})
 var saved: Array = g.history.duplicate(true)
 g.open_stats()
 await process_frame
 var list := g.popup_stack.back().get_child(0).get_child(0) as VBoxContainer
 var selectors := list.get_children().filter(func(child): return child is OptionButton)
 var order := selectors[1] as OptionButton
 var expand := list.get_children().filter(func(child): return child is CheckButton)[0] as CheckButton
 var history_label := list.get_child(expand.get_index() + 1) as Label
 order.select(1)
 order.item_selected.emit(1)
 var expected := [19, 0, 1, 2, 3]
 assert(rows_are_ordered(history_label.text, expected, g))
 # C2208: a sorted list numbers its rows, and the newest view numbers nothing.
 assert("#1 CLASSIC 2,000 pts" in history_label.text and "#2 CLASSIC 1,000 pts" in history_label.text, history_label.text)
 expand.button_pressed = true
 expected.append_array(range(4, 19))
 assert(rows_are_ordered(history_label.text, expected, g))
 order.select(0)
 order.item_selected.emit(0)
 assert(rows_are_ordered(history_label.text, range(20), g))
 assert(not "#1 " in history_label.text, "the newest view numbers nothing")
 # C2025: the row that still holds the mode's best score is marked, and the
 # others are not.
 # C2026: the distance record gets its own mark, and a run can hold both.
 # C2203: the marks print on their own line under the metrics.
 g.stats["normal"] = {"best": 2000, "distance": 219}
 order.select(0)
 order.item_selected.emit(0)
 assert("2,000 pts / 219m / 5 treats / 1m 10s\nBEST \u00b7 LONGEST" in history_label.text, history_label.text)
 assert(not "1,000 pts / 200m / 5 treats / 1m 10s\nBEST" in history_label.text, history_label.text)
 assert(g.history == saved)
 assert(not "MOST\u00a0TREATS" in history_label.text, "a missing record cannot be inferred from the visible rows")
 g.history[19].treats = 12
 g.history[0].treats = 12
 g.stats.normal.treats = 12
 var unsorted: Array = g.history.duplicate(true)
 order.select(3)
 order.item_selected.emit(3)
 assert("2,000 pts / 219m / 12 treats / 1m 10s\nBEST \u00b7 LONGEST \u00b7 MOST\u00a0TREATS" in history_label.text, history_label.text)
 assert("1,000 pts / 200m / 12 treats / 1m 10s\nMOST\u00a0TREATS" in history_label.text, history_label.text)
 assert(history_label.text.count("MOST\u00a0TREATS") == 2 and g.history == unsorted)
 assert(not "LONGEST\u00a0TIME" in history_label.text)
 order.select(4)
 order.item_selected.emit(4)
 assert(not "LONGEST\u00a0TIME" in history_label.text, "No saved time record cannot be inferred from this list")
 g.history[19].seconds = 101
 g.history[3].seconds = 101
 g.stats.normal.seconds = 101
 var time_sorted_snapshot = g.history.duplicate(true)
 order.item_selected.emit(4)
 assert(rows_are_ordered(history_label.text, [3,19,0,1,2], g))
 assert(history_label.text.count("LONGEST\u00a0TIME") == 2 and g.history == time_sorted_snapshot)
 order.select(0)
 order.item_selected.emit(0)
 assert(not "LONGEST\u00a0TIME" in history_label.text)
 g.queue_free()
 await process_frame
 print("PASS sorted run history puts the newest of tied runs first and leaves saved order unchanged")
 quit()

func rows_are_ordered(text: String, indices: Array, g) -> bool:
 var last := -1
 for i in indices:
  var metric := "CLASSIC %s pts / %sm" % [g.format_result_number(2000 if i == 19 else 1000), g.format_result_number(200+i)]
  var found := text.find(metric)
  if found <= last: return false
  last = found
 return true
