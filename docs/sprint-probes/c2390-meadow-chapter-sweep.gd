extends SceneTree
func _init(): call_deferred("run")
func shot(p:String):
 for k in range(3): await process_frame
 root.get_viewport().get_texture().get_image().save_png(p)
func run():
 var args=OS.get_cmdline_user_args()
 var outdir:String=args[0]
 var g=load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(20): await process_frame
 g.options.sound=false; g.options.motion=false
 seed(4242); g.rng.seed = 4242
 g.mode="story"; g.level=0; g.pieces=[]; g.start_level(); g.stop_audio()
 for f in range(3000):
  if g.hearts <= 1: g.hearts = 9
  g._process(1.0/60.0)
  if f % 150 == 0:
   print("f=%d dist=%.0f dew=%d hud=%s msg=%s prog=%s status=%s" % [f, g.distance, g.dew, g.hud.text.replace("\n"," / "), g.message.text.replace("\n"," / "), g.progress_label.text if g.progress_label else "", g.status_label.text if g.status_label else ""])
  if f % 450 == 0:
   await shot(outdir+"/m-f%04d.png" % f)
  if not g.running:
   print("MEADOW ended f=%d dew=%d dist=%.0f" % [f, g.dew, g.distance])
   await shot(outdir+"/m-end.png")
   break
 quit(0)
