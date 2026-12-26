extends SceneTree

func _init(): call_deferred("run")

func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 var saved := [
  {"mode":"story","level":3,"outcome":"level complete","score":870,"distance":252,"treats":9,"seconds":70},
  {"mode":"normal","score":1050,"distance":300,"treats":10,"seconds":85},
 ]
 g.history = saved.duplicate(true)
 g.open_stats()
 await process_frame
 var list := g.popup_stack.back().get_child(0).get_child(0) as VBoxContainer
 var selectors := list.get_children().filter(func(child): return child is OptionButton)
 var filter := selectors[0] as OptionButton
 var order := selectors[1] as OptionButton
 var clear := list.get_children().filter(func(child): return child is Button and child.text == "SHOW RUNS FROM ALL MODES")[0] as Button
 var summary := list.get_child(clear.get_index() - 1) as Label
 assert(filter.visible and not clear.visible and order.visible)
 order.select(1)
 order.item_selected.emit(1)
 order.grab_focus()
 assert(filter.get_item_text(0) == "History: all modes")
 assert(filter.get_item_text(1) == "STORY (1)" and filter.get_item_text(3) == "CLASSIC (1)")
 assert(filter.get_item_text(4) == "RUSH (0)")
 filter.select(1)
 filter.item_selected.emit(1)
 assert(not order.visible and filter.has_focus() and order.selected == 1)
 assert(clear.visible and "STORY 870 pts" in summary.text and "CLASSIC" not in summary.text and "Shown average" not in summary.text)
 clear.grab_focus()
 clear.pressed.emit()
 assert(filter.selected == 0 and filter.has_focus() and order.selected == 1 and not clear.visible)
 assert("CLASSIC 1,050 pts" in summary.text and "STORY 870 pts" in summary.text and g.history == saved)
 filter.select(4)
 filter.item_selected.emit(4)
 assert(not order.visible and clear.visible and "No saved runs for RUSH." in summary.text)
 g.stats["hard"] = {"best": 5000, "runs": 7}
 filter.item_selected.emit(4)
 assert(clear.visible and "No recent runs for RUSH. Your records are still in the stats overview." in summary.text)
 assert(g.stats.hard.best == 5000 and g.history == saved)
 clear.grab_focus()
 clear.pressed.emit()
 assert(filter.has_focus() and filter.selected == 0 and order.visible and order.selected == 1)
 assert(not clear.visible and "Shown average (2 runs)" in summary.text and summary.text.find("CLASSIC 1,050 pts") < summary.text.find("STORY 870 pts"))
 assert(g.history == saved and "across all modes are kept" not in summary.text)
 for i in range(g.HISTORY_LIMIT - saved.size()):
  g.history.append(saved[1].duplicate())
 var retention := "Only the last %d runs across all modes are kept." % g.HISTORY_LIMIT
 filter.item_selected.emit(0)
 assert(retention in summary.text, "the all-mode history explains its limit")
 filter.select(1)
 filter.item_selected.emit(1)
 assert("Showing 1 run" in summary.text and retention in summary.text, "a nonempty filter searches the same window")
 filter.select(4)
 filter.item_selected.emit(4)
 assert(clear.visible and retention in summary.text and "Your records are still in the stats overview." in summary.text, "an empty filter explains why older records can still exist")
 assert(g.history.size() == g.HISTORY_LIMIT and g.stats.hard.best == 5000)
 g.popup_stack.back().queue_free()
 await process_frame
 g.history.clear()
 g.open_stats()
 await process_frame
 list = g.popup_stack.back().get_child(0).get_child(0) as VBoxContainer
 filter = list.get_children().filter(func(child): return child is OptionButton)[0] as OptionButton
 assert(filter.get_item_text(1) == "STORY (0)" and filter.get_item_text(3) == "CLASSIC (0)")
 assert(not filter.visible, "no mode has attempts to filter")
 var csv := list.find_children("*", "Button", true, false).filter(func(child): return child.text == "EXPORT CSV")[0] as Button
 csv.grab_focus()
 assert(csv.find_next_valid_focus() != filter, "empty mode filter stays out of keyboard navigation")
 clear = list.get_children().filter(func(child): return child is Button and child.text == "SHOW RUNS FROM ALL MODES")[0] as Button
 summary = list.get_child(clear.get_index() - 1) as Label
 assert(not clear.visible and not list.get_children().filter(func(child): return child is OptionButton)[1].visible)
 assert(summary.text == "No individual runs saved. Check the overview for your records and totals.")
 g.queue_free()
 await process_frame
 print("PASS an empty mode filter provides a direct reset, preserves sorting and leaves history unchanged")
 quit()
