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
 g.mode="normal"; g.start_level(); g.stop_audio()
 for f in range(240): g._process(1.0/60.0)
 g.spawn_score_pop(g.player.position + Vector3(0,2.2,0), "+50", Color("9fffc8"))
 for f in range(4): g._process(1.0/60.0)
 print("POPS before end=%d" % g.score_pops.size())
 g.finish_run("caught")
 for f in range(4): g._process(1.0/60.0)
 print("POPS at results=%d visible=%s" % [g.score_pops.size(), str(g.score_pops[0].node.visible) if g.score_pops.size()>0 else "n/a"])
 await shot(outdir+"/results-with-pop.png")
 if g.has_method("retry_run"): g.retry_run()
 else: g.start_level()
 for f in range(4): g._process(1.0/60.0)
 print("POPS after retry=%d" % g.score_pops.size())
 if g.score_pops.size()>0: print("POP text=%s visible=%s" % [g.score_pops[0].node.text, str(g.score_pops[0].node.visible)])
 await shot(outdir+"/retry-with-pop.png")
 quit(0)
