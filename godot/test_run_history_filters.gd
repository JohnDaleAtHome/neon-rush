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
 assert(not clear.visible)
 assert(filter.get_item_text(0) == "History: all modes")
 assert(filter.get_item_text(1) == "STORY (1)" and filter.get_item_text(3) == "CLASSIC (1)")
 assert(filter.get_item_text(4) == "RUSH (0)")
 filter.select(1)
 filter.item_selected.emit(1)
 assert(not clear.visible and "STORY 870 pts" in summary.text and "CLASSIC" not in summary.text)
 order.select(1)
 order.item_selected.emit(1)
 filter.select(4)
 filter.item_selected.emit(4)
 assert(clear.visible and "No saved runs for RUSH." in summary.text)
 g.stats["hard"] = {"best": 5000, "runs": 7}
 filter.item_selected.emit(4)
 assert(clear.visible and "No recent runs for RUSH. Your records are still in the stats overview." in summary.text)
 assert(g.stats.hard.best == 5000 and g.history == saved)
 clear.grab_focus()
 clear.pressed.emit()
 assert(filter.has_focus() and filter.selected == 0 and order.selected == 1)
 assert(not clear.visible and summary.text.find("CLASSIC 1050 pts") < summary.text.find("STORY 870 pts"))
 assert(g.history == saved)
 g.popup_stack.back().queue_free()
 await process_frame
 g.history.clear()
 g.open_stats()
 await process_frame
 list = g.popup_stack.back().get_child(0).get_child(0) as VBoxContainer
 filter = list.get_children().filter(func(child): return child is OptionButton)[0] as OptionButton
 assert(filter.get_item_text(1) == "STORY (0)" and filter.get_item_text(3) == "CLASSIC (0)")
 filter.select(4)
 filter.item_selected.emit(4)
 clear = list.get_children().filter(func(child): return child is Button and child.text == "SHOW RUNS FROM ALL MODES")[0] as Button
 summary = list.get_child(clear.get_index() - 1) as Label
 assert(not clear.visible and "No saved runs yet." in summary.text)
 g.queue_free()
 await process_frame
 print("PASS an empty mode filter provides a direct reset, preserves sorting and leaves history unchanged")
 quit()
