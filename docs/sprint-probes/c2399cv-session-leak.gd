extends SceneTree
# C2399cv: a session is many runs, not one long one. Start, play, die, repeat -
# 24 times - and print node count, object count and static memory after each
# run. A leak across runs shows as a steady climb instead of a plateau.
func _init(): call_deferred("run")
var g
func run():
 g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(14): await process_frame
 g.options.sound = false; g.options.motion = false
 root.size = Vector2i(390, 844)
 for i in range(6): await process_frame
 for run in range(24):
  g.mode = "normal"; g.level = 0; g.pieces = []
  g.start_level(); g.stop_audio()
  for f in range(600):
   g._process(1.0/60.0); await process_frame
  print("run ", run,
   " nodes=", Performance.get_monitor(Performance.OBJECT_NODE_COUNT),
   " objects=", Performance.get_monitor(Performance.OBJECT_COUNT),
   " static=", Performance.get_monitor(Performance.MEMORY_STATIC),
   " running=", g.running)
 print("done")
 quit()
