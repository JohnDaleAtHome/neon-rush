extends SceneTree
func _init(): call_deferred("run")
func run_case(mode:String, level:int, tag:String, frames:int):
 var g=load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(20): await process_frame
 g.options.sound=false; g.options.motion=false
 seed(4242); g.rng.seed=4242
 g.mode=mode; g.level=level; g.pieces=["Moon Dew Vial","Silver Lantern","Cinnamon Blossom","Tide Pearl","Eclipse Key"].slice(0,level); g.start_level(); g.stop_audio()
 var times := []
 for f in range(frames):
  if g.hearts <= 1: g.hearts = 9
  var t0 := Time.get_ticks_usec()
  g._process(1.0/60.0)
  times.append(Time.get_ticks_usec() - t0)
  if not g.running: break
 times.sort()
 var n = times.size()
 var total := 0
 for t in times: total += t
 print("PERF %s n=%d mean=%.0fus p50=%d p95=%d p99=%d max=%d" % [tag, n, float(total)/float(n), times[n/2], times[int(n*0.95)], times[int(n*0.99)], times[n-1]])
 g.queue_free()
 for i in range(3): await process_frame
func run():
 await run_case("story", 2, "dunes", 1200)
 await run_case("story", 5, "palace-fight", 1800)
 await run_case("mission", 0, "mission", 1800)
 quit(0)
