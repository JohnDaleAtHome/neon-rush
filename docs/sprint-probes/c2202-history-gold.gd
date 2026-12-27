extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion_system = false
 g.mode = "normal"
 g.stats.erase("normal")
 g.start_level()
 g.set_process(false)
 g.distance = 250.0
 g.collected = 10
 g.elapsed = 40.0
 g._process(0.01)
 g.finish_run("A tall block took your last heart.")
 print("ROW ", str(g.history[0]))
 print("METRICS ", g.history_run_metrics(g.history[0]))
 print("CSV ", g.stats_csv().split("\n")[0], " | ", g.stats_csv().split("\n")[1])
 g.start_level()
 g.set_process(false)
 g.elapsed = 20.0
 g.finish_run("A tall block took your last heart.")
 print("NON_GOLD ", g.history_run_metrics(g.history[0]))
 print("CSV2 ", g.stats_csv().split("\n")[1])
 quit()
