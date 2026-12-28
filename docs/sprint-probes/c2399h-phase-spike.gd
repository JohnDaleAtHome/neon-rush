extends SceneTree
func _init(): call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(20): await process_frame
 g.options.sound=false; g.options.motion=false
 seed(4242); g.rng.seed=4242
 g.mode="mission"; g.start_level(); g.stop_audio()
 var prev_phase: int = int(g.mission_phase)
 var worst := 0
 var worst_f := -1
 var worst_info := ""
 for f in range(2600):
  if g.hearts <= 1: g.hearts = 9
  if g.shadow_gap < 12.0: g.shadow_gap = 40.0
  var t0 := Time.get_ticks_usec()
  g._process(1.0/60.0)
  var dt_us := Time.get_ticks_usec() - t0
  if g.mission_phase != prev_phase:
   print("PHASECHANGE f=%d %d->%d cost=%dus entities=%d" % [f, prev_phase, g.mission_phase, dt_us, g.entities.size()])
   prev_phase = g.mission_phase
  if dt_us > worst:
   worst = dt_us; worst_f = f
   worst_info = "phase=%d entities=%d running=%s" % [g.mission_phase, g.entities.size(), str(g.running)]
  if not g.running: break
 print("SPIKE worst f=%d cost=%dus %s" % [worst_f, worst, worst_info])
 quit(0)
