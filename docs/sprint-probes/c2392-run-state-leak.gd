extends SceneTree
func _init(): call_deferred("run")
func snap(g, tag:String):
 print("%s running=%s hud=[%s] msg=[%s] prog=[%s] status=[%s] pops=%d score=%d dist=%.0f" % [tag, str(g.running), g.hud.text.replace("\n"," / "), g.message.text.replace("\n"," / "), g.progress_label.text if g.progress_label else "", g.status_label.text if g.status_label else "", g.score_pops.size(), int(g.score), g.distance])
func run():
 var g=load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(20): await process_frame
 g.options.sound=false; g.options.motion=false
 seed(4242); g.rng.seed = 4242
 g.mode="normal"; g.start_level(); g.stop_audio()
 for f in range(60): g._process(1.0/60.0)
 snap(g, "A-first-run")
 # force a hazard hit so the status strip carries text
 g.status_label.text = "HAY BALE HIT: -1 HEART"
 g.pickup_feedback = "SO CLOSE!"; g.pickup_feedback_time = 2.0
 g.spawn_score_pop(g.player.position + Vector3(0,2.2,0), "+50", Color("9fffc8"))
 for f in range(5): g._process(1.0/60.0)
 snap(g, "B-before-end")
 g.finish_run("caught")
 for f in range(5): g._process(1.0/60.0)
 snap(g, "C-results")
 # retry the same mode the way the card's button does
 if g.has_method("retry_run"): g.retry_run()
 else: g.start_level()
 for f in range(5): g._process(1.0/60.0)
 snap(g, "D-retry-fresh")
 for f in range(60): g._process(1.0/60.0)
 snap(g, "E-retry-1s")
 quit(0)
