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
 g.mode="daily"; g.start_level(); g.stop_audio()
 for f in range(400):
  if g.hearts <= 1: g.hearts = 9
  g._process(1.0/60.0)
  if f in [0, 60, 200, 380]:
   print("f=%d dist=%.0f hud=%s msg=%s prog=%s status=%s" % [f, g.distance, g.hud.text.replace("\n"," / "), g.message.text.replace("\n"," / "), g.progress_label.text if g.progress_label else "", g.status_label.text if g.status_label else ""])
   await shot(outdir+"/d-f%03d.png" % f)
 quit(0)
