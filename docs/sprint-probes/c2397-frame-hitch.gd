extends SceneTree
func _init(): call_deferred("run")
func run_case(spike:bool, tag:String):
 var g=load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(20): await process_frame
 g.options.sound=false; g.options.motion=false
 seed(4242); g.rng.seed=4242
 g.mode="normal"; g.start_level(); g.stop_audio()
 for i in range(240): g._process(1.0/60.0)
 var pre = {"dist":g.distance, "hits":g.run_hits, "hearts":g.hearts, "running":g.running}
 if spike:
  g._process(0.5)
 else:
  for i in range(30): g._process(1.0/60.0)
 var post = {"dist":g.distance, "hits":g.run_hits, "hearts":g.hearts, "running":g.running}
 print("SPIKE %s dist %.1f->%.1f (delta %.1f) hits %d->%d hearts %d->%d running %s->%s" % [tag, pre.dist, post.dist, post.dist-pre.dist, pre.hits, post.hits, pre.hearts, post.hearts, str(pre.running), str(post.running)])
 # nearest entity ahead
 var nearest := 999.0
 for e in g.entities:
  if is_instance_valid(e) and e.position.z < 0.0:
   nearest = minf(nearest, -e.position.z)
 print("SPIKE %s nearest hazard ahead=%.1fm entities=%d" % [tag, nearest, g.entities.size()])
 g.queue_free()
 for i in range(3): await process_frame
func run():
 await run_case(false, "30-normal-frames")
 await run_case(true, "one-0.5s-spike")
 quit(0)
