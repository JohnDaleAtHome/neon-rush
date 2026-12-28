extends SceneTree
func _init(): call_deferred("run")
func shot(p:String):
 for k in range(4): await process_frame
 root.get_viewport().get_texture().get_image().save_png(p)
func run():
 var args=OS.get_cmdline_user_args()
 var outdir:String=args[0]
 var g=load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(20): await process_frame
 g.options.sound=false; g.options.motion=false
 seed(4242); g.rng.seed=4242
 g.mode="story"; g.level=5; g.pieces=["Moon Dew Vial","Silver Lantern","Cinnamon Blossom","Tide Pearl","Eclipse Key"]; g.start_level(); g.stop_audio()
 for f in range(120): g._process(1.0/60.0)
 g.begin_finale()
 for f in range(90): g._process(1.0/60.0)
 g.toggle_pause()
 for f in range(3): g._process(1.0/60.0)
 print("PAUSE CARD: %s" % g.message.text.replace("\n"," / "))
 g.toggle_pause()
 for f in range(600):
  if g.hearts <= 1: g.hearts = 9
  g._process(1.0/60.0)
  if f % 150 == 0:
   print("FIN f=%d hud=%s msg=%s prog=%s status=%s stars=%d" % [f, g.hud.text.replace("\n"," / "), g.message.text.replace("\n"," / "), g.progress_label.text if g.progress_label else "", g.status_label.text if g.status_label else "", g.finale_stars])
  if f in [60, 300, 600, 900]:
   await shot(outdir+"/fin-%04d.png" % f)
  if not g.running:
   print("FIN ended f=%d stars=%d" % [f, g.finale_stars])
   await shot(outdir+"/fin-end.png")
   break
 quit(0)
