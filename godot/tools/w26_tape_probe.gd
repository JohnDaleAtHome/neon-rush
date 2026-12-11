extends SceneTree
# Tape crossing probe: run past the staged best distance, verify celebration fires once.
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.rng.seed = 104729
 g.mode = "normal"
 g.level = 0
 g.options.sound = false
 g.options.light = false
 g.options.motion = false
 g.stats["normal"] = {"best": 500, "distance": 120, "treats": 0, "seconds": 0, "runs": 3}
 g.start_level(); g.stop_audio()
 g.apply_options()
 g.spawn_time = 9999
 g.lane = 1
 var dt = 1.0 / 60.0
 var saw_pop = false
 var frames_after = 0
 for i in range(700):
  g._process(dt)
  for p in g.score_pops:
   if p.node.text == "BEST DISTANCE!": saw_pop = true
  if g.distance >= 122: break
 print("PROBE dist=", snappedf(g.distance, 0.1), " pop_seen=", saw_pop, " tape_cleared=", g.best_tape == null, " tape_dist=", g.best_tape_dist)
 quit(0)
