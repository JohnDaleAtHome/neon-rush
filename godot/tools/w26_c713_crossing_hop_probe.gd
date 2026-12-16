extends SceneTree
# W26 cycle 713: launch-pad hop probe - prints the character animation
# across the scripted crossing hop (unlock at 1.4s) on story level 0.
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
 g.begin_unlock()
 for t in range(200):
  g._process(1.0/60.0)
  if t % 6 == 0 or (g.height > 0.0 and t % 2 == 0):
   print("T+", "%.2f" % (t / 60.0), " action=", g.current_action, " height=", "%.2f" % g.height, " takeoff_t=", "%.2f" % g.takeoff_t, " land_t=", "%.2f" % g.land_t)
  if g.height == 0.0 and g.land_t == 0.0 and t > 130: break
 quit(0)
