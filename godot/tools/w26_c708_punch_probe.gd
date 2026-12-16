extends SceneTree
# W26 cycle 708: guardian Punch probe - prints the character animation
# around a moonlight shot. The clip shipped in the model but was never
# played before this cycle.
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.rng.seed = 104729
 g.mode = "story"
 g.level = 5
 g.pieces = g.PIECES.duplicate()
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = false
 g.options.light = false
 g.start_level()
 g.stop_audio()
 for t in range(18): g._process(1.0/60.0)
 print("PRE-FIRE action=", g.current_action)
 g.input_action(3)
 for t in range(30):
  g._process(1.0/60.0)
  if t % 6 == 0: print("T+", "%.2f" % (t / 60.0), " action=", g.current_action, " react_t=", "%.2f" % g.react_t)
 quit(0)
