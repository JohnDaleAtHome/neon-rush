extends SceneTree
# W26 cycle 710: landing clip probe - prints the character animation around
# a jump's touchdown. The shipped Jump_Land clip was never played before
# this cycle.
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
 print("PRE-JUMP action=", g.current_action)
 g.input_action(0)
 for t in range(90):
  g._process(1.0/60.0)
  if t % 3 == 0: print("T+", "%.2f" % (t / 60.0), " action=", g.current_action, " height=", "%.2f" % g.height, " land_t=", "%.2f" % g.land_t)
 quit(0)
