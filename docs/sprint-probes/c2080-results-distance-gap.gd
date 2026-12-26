extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = true
 g.stats["chase"] = {"best": 2400, "distance": 400, "treats": 20, "seconds": 90, "runs": 3}
 g.mode = "chase"
 g.start_level()
 g.set_process(false)
 g.distance = 319.0
 g.score = 2118
 g.collected = 12
 g.elapsed = 70
 g.finish_run("The Shadow caught up.", "CAUGHT")
 print("CARD: ", g.message.text.replace("\n", " | "))
 for i in range(14): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2080-results-distance-%s.png" % OS.get_cmdline_user_args()[0]) == OK)
 quit()
