extends SceneTree
# C2399dx: does RESUME stutter? Pausing stops the music, hides the card and
# restarts the run's own effects; if any of that costs a long frame the player
# sees a jerk the moment they tap RESUME. Measures wall-clock time per frame
# for the first 40 frames after a resume and compares it with 40 frames of
# ordinary running.
func _init(): call_deferred("run")
func frame_ms(g) -> float:
 var t0 := Time.get_ticks_usec()
 g._process(1.0/60.0)
 return float(Time.get_ticks_usec() - t0) / 1000.0
func stats_ms(vals: Array) -> String:
 var total := 0.0
 var worst := 0.0
 for v in vals:
  total += v
  worst = maxf(worst, v)
 return "avg=%.2fms worst=%.2fms" % [total / maxf(1.0, float(vals.size())), worst]
func run():
 var g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(14): await process_frame
 g.options.sound = false; g.options.motion = false
 g.mode = "normal"; g.level = 0; g.pieces = []
 g.start_level(); g.stop_audio()
 for i in range(120):
  if g.hearts <= 1: g.hearts = 3
  frame_ms(g)
  if i % 10 == 0: await process_frame
 var plain: Array = []
 for i in range(40):
  plain.append(frame_ms(g))
  if i % 10 == 0: await process_frame
 print("ordinary run: ", stats_ms(plain))
 g.toggle_pause()
 for i in range(20):
  frame_ms(g)
  if i % 10 == 0: await process_frame
 g.toggle_pause()
 var after: Array = []
 for i in range(40):
  after.append(frame_ms(g))
  if i % 10 == 0: await process_frame
 print("after resume: ", stats_ms(after))
 print("first 6 frames after resume: ", after.slice(0, 6).map(func(v): return snappedf(v, 0.01)))
 print("paused=", g.paused, " running=", g.running)
 quit(0)
