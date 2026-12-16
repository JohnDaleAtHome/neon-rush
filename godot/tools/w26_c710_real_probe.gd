extends SceneTree
# W26 cycle 710 debug: landing clip under real process frames (uncapped dt).
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.rng.seed = 104729
 g.mode = "story"
 g.level = 0
 g.pieces = []
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = false
 g.options.light = false
 g.start_level()
 g.stop_audio()
 for t in range(18): await process_frame
 print("PRE-JUMP action=", g.current_action)
 g.input_action(0)
 for t in range(200):
  await process_frame
  print("F", t, " action=", g.current_action, " height=", "%.3f" % g.height, " land_t=", "%.2f" % g.land_t, " takeoff_t=", "%.2f" % g.takeoff_t)
  if t > 30 and g.current_action == "Run" and g.height == 0.0: break
 quit(0)
