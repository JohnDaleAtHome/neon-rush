extends SceneTree
func _init(): call_deferred("run")
func run_case(dt:float, seconds:float, tag:String):
 var g=load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(20): await process_frame
 g.options.sound=false; g.options.motion=false
 seed(4242); g.rng.seed=4242
 g.mode="normal"; g.start_level(); g.stop_audio()
 var steps=int(seconds/dt)
 for i in range(steps):
  if g.hearts <= 1: g.hearts = 9
  g._process(dt)
 print("DT %s dt=%.4f steps=%d dist=%.1f score=%d hits=%d speed=%.2f running=%s" % [tag, dt, steps, g.distance, int(g.score), g.run_hits, g.speed, str(g.running)])
 g.queue_free()
 for i in range(3): await process_frame
func run():
 await run_case(1.0/60.0, 12.0, "60fps")
 await run_case(1.0/30.0, 12.0, "30fps")
 await run_case(1.0/20.0, 12.0, "20fps")
 await run_case(1.0/120.0, 12.0, "120fps")
 quit(0)
