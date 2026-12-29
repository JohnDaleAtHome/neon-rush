extends SceneTree
# C2399er: settles the "standing still clears the Daily" question. Starts a
# Daily run six times with different gameplay seeds, parks the player in the
# centre lane and records which lanes the hazards use and whether the run
# survives. Verdict on 2026-12-29: hazards are spread over all three lanes and
# a stationary player dies in 5 of 6 seeds - today's route was a low-hazard
# coincidence, not a spawner rule.
# Run: godot --headless --path godot --script res://<this file copied into godot/>
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(14): await process_frame
 g.options.sound = false; g.options.motion = false
 for trial in range(6):
  g.mode = "daily"; g.level = 0; g.pieces = []
  g.start_level()
  g.rng.seed = 4100 + trial * 977
  g.lane = 1
  var seen := {}
  var frames := 0
  while frames < 1800 and g.running and float(g.distance) < 300.0:
   await process_frame
   frames += 1
   g.lane = 1
   for item in g.entities:
    if str(item.get_meta("kind", "?")) == "orb": continue
    var iid: int = item.get_instance_id()
    if not seen.has(iid): seen[iid] = int(item.get_meta("lane", -1))
  var per_lane := {}
  for iid in seen: per_lane[seen[iid]] = int(per_lane.get(seen[iid], 0)) + 1
  print("trial=%d seed=%d hazards=%d per_lane=%s dist=%.0fm survived=%s" % [trial, g.rng.seed, seen.size(), str(per_lane), float(g.distance), str(g.running)])
  g.running = false
  g.paused = false
 quit(0)
