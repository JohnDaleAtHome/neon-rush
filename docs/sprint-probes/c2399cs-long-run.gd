extends SceneTree
# C2399cs: does a long run leak or slow down? Drives the real _process loop and
# prints node count, object count, static memory and the wall time of each
# 600-frame block, so a leak shows as a steady climb.
# LIMIT: without input the run ends in about ten seconds (a hazard takes it), so
# this measures the idle/run-over path only - nodes and memory stay flat there
# (704 nodes, 80.4 MB static, 4.14 s per 600 headless frames). For a real long
# run it needs an auto-dodge: steer to a lane with no hazard in front, then the
# same block prints become the leak test.
func _init(): call_deferred("run")
var g
func run():
 g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(14): await process_frame
 g.options.sound = false; g.options.motion = false
 root.size = Vector2i(390, 844)
 for i in range(6): await process_frame
 g.mode = "normal"; g.level = 0; g.pieces = []
 g.start_level(); g.stop_audio()
 print("start nodes=", Performance.get_monitor(Performance.OBJECT_NODE_COUNT),
  " objects=", Performance.get_monitor(Performance.OBJECT_COUNT),
  " static=", Performance.get_monitor(Performance.MEMORY_STATIC))
 var block_start := Time.get_ticks_usec()
 for f in range(1, 7201):
  # keep the run alive so the loop keeps spawning and recycling hazards
  if g.hearts <= 1: g.hearts = 3
  g._process(1.0 / 60.0); await process_frame
  if f % 600 == 0:
   var now := Time.get_ticks_usec()
   print("t=", f / 60, "s nodes=", Performance.get_monitor(Performance.OBJECT_NODE_COUNT),
    " objects=", Performance.get_monitor(Performance.OBJECT_COUNT),
    " static=", Performance.get_monitor(Performance.MEMORY_STATIC),
    " entities=", g.entities.size(),
    " block_ms=", (now - block_start) / 1000.0,
    " running=", g.running)
   block_start = now
 print("done")
 quit()
