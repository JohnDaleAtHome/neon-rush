extends SceneTree
func _init(): call_deferred("run")
func run():
 var args=OS.get_cmdline_user_args()
 var g=load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(30): await process_frame
 g.options.sound=false; g.options.motion=false
 seed(4242); g.rng.seed=4242
 g.mode="story"; g.level=3; g.pieces=["amber","cyan","violet"].slice(0,3); g.start_level(); g.stop_audio()
 var peak_static=0.0; var peak_draw=0; var peak_obj=0; var peak_tex=0.0
 for f in range(900):
  if g.hearts <= 1: g.hearts = 9
  if g.shadow_gap < 12.0: g.shadow_gap = 40.0
  g._process(1.0/60.0)
  await process_frame
  var st=Performance.get_monitor(Performance.MEMORY_STATIC)
  var dc=Performance.get_monitor(Performance.RENDER_TOTAL_DRAW_CALLS_IN_FRAME)
  var ob=Performance.get_monitor(Performance.RENDER_TOTAL_OBJECTS_IN_FRAME)
  var vt=Performance.get_monitor(Performance.RENDER_VIDEO_MEM_USED)
  peak_static=maxf(peak_static,st); peak_draw=maxi(peak_draw,int(dc)); peak_obj=maxi(peak_obj,int(ob)); peak_tex=maxf(peak_tex,vt)
  if f % 150 == 0:
   print("f=%d static=%.1fMB draw=%d obj=%d vram=%.1fMB fps=%d proc=%.2fms" % [f, st/1048576.0, int(dc), int(ob), vt/1048576.0, int(Performance.get_monitor(Performance.TIME_FPS)), Performance.get_monitor(Performance.TIME_PROCESS)*1000.0])
 print("PEAK static=%.1fMB draw=%d obj=%d vram=%.1fMB" % [peak_static/1048576.0, peak_draw, peak_obj, peak_tex/1048576.0])
 quit(0)
