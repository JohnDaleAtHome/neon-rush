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
 g.mode="story"; g.level=3; g.pieces=["amber","cyan","violet"].slice(0,3); g.start_level(); g.stop_audio()
 for f in range(3000):
  if g.hearts <= 1: g.hearts = 9
  if g.shadow_gap<12.0: g.shadow_gap=40.0
  g._process(1.0/60.0)
  if g.pending_advance: break
 g.on_action()
 for f in range(120): g._process(1.0/60.0)
 g.toggle_pause()
 for f in range(4): g._process(1.0/60.0)
 print("PAUSE: %s" % g.message.text.replace("\n"," / "))
 await shot(outdir+"/pause-card.png")
 quit(0)
