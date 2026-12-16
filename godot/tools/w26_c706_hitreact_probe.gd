extends SceneTree
# W26 cycle 706: HitReact flinch probe - prints the character animation
# around a surviving hit in full motion. The clip shipped in the model but
# was never played before this cycle.
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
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
 for t in range(18): g._process(1.0/60.0)
 print("PRE-HIT action=", g.current_action)
 g.guard = 0.0
 g.hurt()
 for t in range(45):
  g._process(1.0/60.0)
  if t % 6 == 0: print("T+", "%.2f" % (t / 60.0), " action=", g.current_action, " react_t=", "%.2f" % g.react_t)
 quit(0)
