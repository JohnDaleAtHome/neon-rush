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
 for f in range(1400):
  if g.hearts <= 1: g.hearts = 9
  g._process(1.0/60.0)
  if not g.running: break
 await shot(outdir+"/at-card.png")
 print("PLATE fade_t=%.2f panel_alpha=%.2f panel_visible=%s" % [g.beat_fade_t, g.panel.modulate.a, str(g.panel.visible)])
 for f in range(60): g._process(1.0/60.0)
 await shot(outdir+"/after-1s.png")
 print("PLATE 1s fade_t=%.2f panel_alpha=%.2f" % [g.beat_fade_t, g.panel.modulate.a])
 for f in range(120): g._process(1.0/60.0)
 await shot(outdir+"/after-3s.png")
 print("PLATE 3s fade_t=%.2f panel_alpha=%.2f" % [g.beat_fade_t, g.panel.modulate.a])
 quit(0)
