extends SceneTree
func _init(): call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(20): await process_frame
 g.options.sound=false; g.options.motion=false
 seed(4242); g.rng.seed=4242
 var names=["Meadow","Dunes","Grove","Sea","Comet","Palace"]
 for lvl in range(6):
  g.mode="story"; g.level=lvl; g.pieces=g.PIECES.slice(0,lvl)
  var t=Time.get_ticks_msec()
  g.start_level(); g.stop_audio()
  var ms=Time.get_ticks_msec()-t
  var peak=0; var peakobj=0
  for f in range(120):
   if g.hearts<=1: g.hearts=9
   if g.shadow_gap<12.0: g.shadow_gap=40.0
   g._process(1.0/60.0); await process_frame
   peak=maxi(peak,int(Performance.get_monitor(Performance.RENDER_TOTAL_DRAW_CALLS_IN_FRAME)))
   peakobj=maxi(peakobj,int(Performance.get_monitor(Performance.RENDER_TOTAL_OBJECTS_IN_FRAME)))
  print("L%d %-8s enter=%3d ms draw=%3d objects=%3d bound=%d" % [lvl,names[lvl],ms,peak,peakobj,g.bound_visuals.size()])
 quit(0)
