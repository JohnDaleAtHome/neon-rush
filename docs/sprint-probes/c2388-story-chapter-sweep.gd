extends SceneTree
func _init(): call_deferred("run")
func shot(p:String):
 for k in range(3): await process_frame
 root.get_viewport().get_texture().get_image().save_png(p)
func run():
 var args=OS.get_cmdline_user_args()
 var outdir:String=args[0]
 var lvl:int=int(args[1])
 var g=load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(20): await process_frame
 g.options.sound=false; g.options.motion=false
 seed(4242); g.rng.seed = 4242
 g.mode="story"; g.level=lvl; g.pieces=["amber","cyan","violet","green","white"].slice(0,lvl); g.start_level(); g.stop_audio()
 for f in range(2400):
  if g.hearts <= 1: g.hearts = 9
  if g.shadow_gap<12.0: g.shadow_gap=40.0
  g._process(1.0/60.0)
  if f % 200 == 0:
   print("L%d f=%d dist=%.0f hud=%s msg=%s prog=%s status=%s" % [lvl, f, g.distance, g.hud.text.replace("\n"," / "), g.message.text.replace("\n"," / "), g.progress_label.text if g.progress_label else "", g.status_label.text if g.status_label else ""])
  if f % 400 == 0:
   await shot(outdir+"/l%d-f%04d.png" % [lvl, f])
  if not g.running:
   print("L%d ended f=%d dist=%.0f" % [lvl, f, g.distance])
   await shot(outdir+"/l%d-end.png" % lvl)
   break
 quit(0)
