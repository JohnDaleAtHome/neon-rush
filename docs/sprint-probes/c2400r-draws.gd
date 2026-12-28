extends SceneTree
func _init(): call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(30): await process_frame
 g.options.sound=false; g.options.motion=false
 seed(4242); g.rng.seed=4242
 var names=["Neon Meadow","Silver Dunes","Cinnamon Grove","Storm Sea","Shadow Comet","Guanghan Palace"]
 for lvl in range(6):
  g.mode="story"; g.level=lvl; g.pieces=g.PIECES.slice(0,lvl); g.start_level(); g.stop_audio()
  var peak=0; var peakobj=0; var peakmesh=0
  for f in range(240):
   if g.hearts <= 1: g.hearts = 9
   if g.shadow_gap < 12.0: g.shadow_gap = 40.0
   g._process(1.0/60.0)
   await process_frame
   peak=maxi(peak,int(Performance.get_monitor(Performance.RENDER_TOTAL_DRAW_CALLS_IN_FRAME)))
   peakobj=maxi(peakobj,int(Performance.get_monitor(Performance.RENDER_TOTAL_OBJECTS_IN_FRAME)))
   peakmesh=maxi(peakmesh,int(Performance.get_monitor(Performance.RENDER_TOTAL_PRIMITIVES_IN_FRAME)))
  print("L%d %-16s draw=%3d objects=%3d prims=%6d nodes=%d" % [lvl, names[lvl], peak, peakobj, peakmesh, int(Performance.get_monitor(Performance.OBJECT_NODE_COUNT))])
 for m in ["easy","chase","daily","mission"]:
  g.mode=m; g.level=0; g.pieces=[]; g.start_level(); g.stop_audio()
  var peak=0; var peakobj=0; var peakmesh=0
  for f in range(240):
   if g.hearts <= 1: g.hearts = 9
   if g.shadow_gap < 12.0: g.shadow_gap = 40.0
   g._process(1.0/60.0)
   await process_frame
   peak=maxi(peak,int(Performance.get_monitor(Performance.RENDER_TOTAL_DRAW_CALLS_IN_FRAME)))
   peakobj=maxi(peakobj,int(Performance.get_monitor(Performance.RENDER_TOTAL_OBJECTS_IN_FRAME)))
   peakmesh=maxi(peakmesh,int(Performance.get_monitor(Performance.RENDER_TOTAL_PRIMITIVES_IN_FRAME)))
  print("%-6s %-16s draw=%3d objects=%3d prims=%6d nodes=%d" % [m, "", peak, peakobj, peakmesh, int(Performance.get_monitor(Performance.OBJECT_NODE_COUNT))])
 quit(0)
