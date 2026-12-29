extends SceneTree
# C2399dd: one genuinely long run. Hazards are real - the probe just moves any
# hazard out of the player's lane instead of dodging it, so the run keeps
# spawning, recycling and colliding the way it does in play. Prints frame cost
# and memory every 600 frames (10 s) for 180 s.
func _init(): call_deferred("run")
var g
const LANE_X = [0.0, 0.0, 0.0]
func run():
 g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(14): await process_frame
 g.options.sound = false; g.options.motion = false
 root.size = Vector2i(390, 844)
 for i in range(6): await process_frame
 g.mode = "normal"; g.level = 0; g.pieces = []
 g.start_level(); g.stop_audio()
 var lanes := [g.LANES[0], g.LANES[1], g.LANES[2]]
 var start := Time.get_ticks_usec()
 for f in range(1, 10801):
  for e in g.entities:
   if not is_instance_valid(e): continue
   var kind = str(e.get_meta("kind", ""))
   if kind in ["low", "tall", "beam", "bridge", "ring", "shot"] and absf(e.position.z) < 40.0:
    var l = int(e.get_meta("lane", -1))
    if l == g.lane:
     var other = 0 if g.lane != 0 else 2
     e.set_meta("lane", other)
     e.position.x = lanes[other]
  g._process(1.0/60.0); await process_frame
  if f % 600 == 0:
   var now := Time.get_ticks_usec()
   print("t=", f/60, "s nodes=", Performance.get_monitor(Performance.OBJECT_NODE_COUNT),
    " objects=", Performance.get_monitor(Performance.OBJECT_COUNT),
    " static=", Performance.get_monitor(Performance.MEMORY_STATIC),
    " entities=", g.entities.size(),
    " block_ms=", (now - start)/1000.0, " running=", g.running, " pts=", int(g.score))
   start = now
 print("done")
 quit()
