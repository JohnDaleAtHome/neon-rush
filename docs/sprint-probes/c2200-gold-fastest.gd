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
 # Run 1: gold at 100s.
 g.start_level(); g.set_process(false)
 g.distance = 250.0; g.collected = 10; g.elapsed = 100.0
 g._process(0.01)
 print("R1 goal ", g.run_goal, " gold_at ", g.gold_at)
 g.elapsed = 140.0
 g.finish_run("A tall block took your last heart.")
 print("R1 saved ", g.stats.normal.get("gold_fastest", -1))
 # Run 2: gold at 80s.
 g.start_level(); g.set_process(false)
 g.distance = 250.0; g.collected = 10; g.elapsed = 80.0
 g._process(0.01)
 g.finish_run("A tall block took your last heart.")
 print("R2 saved ", g.stats.normal.get("gold_fastest", -1))
 # Run 3: never reaches gold.
 g.start_level(); g.set_process(false)
 g.elapsed = 60.0
 g.finish_run("A tall block took your last heart.")
 print("R3 saved ", g.stats.normal.get("gold_fastest", -1))
 print("RECORDS ", g.mode_records_text("normal", g.stats.normal).replace("\n", " / "))
 quit()
