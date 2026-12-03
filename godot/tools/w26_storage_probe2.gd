extends SceneTree
# Step 29b: storage warning popup display after failed saves.
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.save_options()
 g.save_stats()
 for i in range(4): await process_frame
 var labels = get_nodes_in_group("storage_warning_labels")
 var visible_count = 0
 for l in labels: if l.visible: visible_count += 1
 print("WARN set=", g.storage_warning != "", " labels=", labels.size(), " visible=", visible_count)
 print("TEXT ok=", labels.size() > 0 and labels[0].text == "Saving may not persist after closing. Journey progress and preferences may reset. Stats exports preserve records only, not journey progress.")
 print("POPUPS open=", g.popup_stack.size())
 quit(0)
