extends SceneTree
# W26 cycle 712: shield ring pop probe - fires into the CLOSED shield and
# prints the eclipse ring scale around the absorb. Boss clock pinned at
# 10.0s: closed window (fmod < 2.4) with lane 1 (int(10/2.4)%3 == 1).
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
 g.boss_clock = 10.0
 g.boss.position.x = 0.0
 g.input_action(3)
 var saw_pop = false
 for t in range(120):
  g.boss_clock = 10.0
  g._process(1.0/60.0)
  var ring_scale: float = g.boss.get_node("EclipseRing").scale.x
  if g.boss_ring_pop_t > 0.0: saw_pop = true
  if t % 10 == 0 or g.boss_ring_pop_t > 0.0:
   print("T+", "%.2f" % (t / 60.0), " hp=", g.boss_hp, " open=", g.last_open, " pop_t=", "%.2f" % g.boss_ring_pop_t, " ring_scale=", "%.3f" % ring_scale)
  if saw_pop and g.boss_ring_pop_t == 0.0: break
 print("DONE saw_pop=", saw_pop)
 quit(0)
