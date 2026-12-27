extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion_system = false
 g.stats.erase("chase")
 # Run 1: survives 7.4m, ends on a hazard.
 g.mode = "chase"
 g.start_level()
 g.set_process(false)
 g.closest_shadow_gap = 7.4
 g.shadow_gap = 9.0
 g.finish_run("A tall block ended the run.")
 print("RUN1 saved ", g.stats.chase.get("closest", -1.0))
 # Run 2: caught - the catch does not set a record.
 g.start_level()
 g.set_process(false)
 g.closest_shadow_gap = 2.6
 g.finish_run("The Shadow caught up.", "CAUGHT")
 print("RUN2 saved ", g.stats.chase.get("closest", -1.0))
 # Run 3: survives closer than the record.
 g.start_level()
 g.set_process(false)
 g.closest_shadow_gap = 5.1
 g.shadow_gap = 8.0
 g.toggle_pause()
 print("RUN3 pause ", g.message.text.replace("\n", " / "))
 g.toggle_pause()
 g.finish_run("An arch ended the run.")
 print("RUN3 saved ", g.stats.chase.get("closest", -1.0))
 print("RECORDS ", g.mode_records_text("chase", g.stats.chase).replace("\n", " / "))
 quit()
