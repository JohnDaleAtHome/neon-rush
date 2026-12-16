extends SceneTree
# W26 cycle 729: the count-up lasts 1.0s for ordinary runs and stretches
# toward 2.0s for big ones, with the numbers consistent throughout.
func _init(): call_deferred("run")
func scenario(pts: int) -> Array:
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.rng.seed = 104729
 g.mode = "normal"
 g.pieces = []
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = false
 g.options.light = false
 g.start_level()
 g.stop_audio()
 for t in range(18): g._process(1.0/60.0)
 g.score = pts
 g.distance = 180
 g.collected = 2
 g.elapsed = 47.0
 g.hearts = 1
 g.guard = 0.0
 g.hurt()
 var frames = 0
 while g.beat_countup_target >= 0 and frames < 600:
  g._process(1.0/60.0)
  frames += 1
 var dur = g.get("beat_countup_dur")
 var ok = g.message.text.contains("%d points" % pts)
 g.queue_free()
 return [frames, dur, ok]
func run():
 print("SMALL: ", await scenario(237))
 print("BIG: ", await scenario(9000))
 quit(0)
