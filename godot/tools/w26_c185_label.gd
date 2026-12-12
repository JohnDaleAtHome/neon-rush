extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode = "daily"
 print("FRESH=", g.start_action_label())
 g.stats["daily_last_date"] = g.daily_date()
 print("CLEARED=", g.start_action_label())
 g.mode = "normal"
 print("NORMAL=", g.start_action_label())
 quit(0)
