extends SceneTree
# C2399ep: a Daily run cleared 300m in the browser with no input at all. This
# probe parks the player in each lane in turn and reports which lanes the
# hazards actually occupy, so "no input clears it" can be told apart from a
# spawner that never uses the player's lane.
# Run: godot --headless --path godot --script res://<this file copied into godot/>
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(14): await process_frame
 g.options.sound = false; g.options.motion = false
 for mode_name in ["daily", "normal"]:
  for want in [0, 1, 2]:
   g.mode = mode_name
   g.level = 0
   g.pieces = []
   g.start_level()
   g.lane = want
   var frames := 0
   var lanes := {}
   while frames < 900 and g.running:
    await process_frame
    frames += 1
    g.lane = want
    for item in g.entities:
     if str(item.get_meta("kind", "?")) == "orb": continue
     var ln: int = int(item.get_meta("lane", -1))
     lanes[ln] = int(lanes.get(ln, 0)) + 1
   print("%-6s player_lane=%d frames=%d dist=%.0fm running=%s hazard_lane_samples=%s" % [
    mode_name, want, frames, float(g.distance), str(g.running), str(lanes)])
   g.running = false
   g.paused = false
 quit(0)
