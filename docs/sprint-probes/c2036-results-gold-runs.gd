extends SceneTree
func _init(): call_deferred("run")
func run():
 var tag: String = OS.get_cmdline_user_args()[0]
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.set_process(false)
 g.options.sound=false; g.options.light=false; g.options.motion=true; g.options.stars=false
 g.stats["normal"] = {"best": 4200, "distance": 640, "treats": 24, "runs": 12, "seconds": 950, "golds": 3}
 g.mode="normal"; g.start_level(); g.spawn_time=9999.0
 for i in range(10): g._process(1.0/60.0)
 g.score=1500.0; g.distance=260.0; g.collected=10
 g.run_goal = true
 g.finish_run("A tall block ended the run.")
 for i in range(3): await process_frame
 print(tag, ": results: ", g.message.text.replace("\n"," | "))
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2036-gold-runs-%s.png" % tag) == OK)
 quit()
