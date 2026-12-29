extends SceneTree
# C2399eo: a Daily run cleared 300m in the browser with no input at all. Does
# the Daily route really leave a stationary player unhit, or was that one lucky
# route? Runs Daily and Classic side by side with no input and reports distance,
# hearts, treats and whether the run ended on its own.
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(14): await process_frame
 g.options.sound = false; g.options.motion = false
 for mode_name in ["daily", "normal"]:
  g.mode = mode_name
  g.level = 0
  g.pieces = []
  g.start_level()
  var frames := 0
  var min_hearts := g.hearts
  var hit_at := -1.0
  while frames < 4000 and g.running and g.distance < 300.0:
   await process_frame
   frames += 1
   if g.hearts < min_hearts:
    min_hearts = g.hearts
    if hit_at < 0.0: hit_at = g.distance
  print("%-6s frames=%d distance=%.0fm hearts=%d min_hearts=%d treats=%d first_hit_at=%s ended=%s elapsed=%.1fs" % [
   mode_name, frames, g.distance, g.hearts, min_hearts, g.collected,
   ("%.0fm" % hit_at) if hit_at >= 0.0 else "never", str(not g.running), g.elapsed])
  g.running = false
  g.paused = false
 quit(0)
