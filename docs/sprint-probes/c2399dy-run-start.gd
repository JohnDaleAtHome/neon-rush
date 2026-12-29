extends SceneTree
# C2399dy: how long does BEGIN JOURNEY take to become playable? Measures the
# wall-clock cost of start_level() itself and of the frames right after it, for
# a Story chapter, an endless run and the Daily, so a slow start shows up as a
# number instead of a feeling.
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(14): await process_frame
 g.options.sound = false; g.options.motion = false
 # Each mode is started twice: the first start in a mode may carry one-time
 # asset loads, the second shows what a repeat run costs.
 for mode_name in ["story", "normal", "daily", "mission", "story", "normal"]:
  g.mode = mode_name
  g.level = 0
  g.pieces = []
  var t0 := Time.get_ticks_usec()
  g.start_level()
  var start_ms := float(Time.get_ticks_usec() - t0) / 1000.0
  var frames: Array = []
  for i in range(10):
   var f0 := Time.get_ticks_usec()
   g._process(1.0/60.0)
   frames.append(snappedf(float(Time.get_ticks_usec() - f0) / 1000.0, 0.01))
   if i % 5 == 0: await process_frame
  print("%-8s start_level=%.2fms frames=%s" % [mode_name, start_ms, frames])
  g.running = false
  g.paused = false
 quit(0)
