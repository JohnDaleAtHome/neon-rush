extends SceneTree

func _init(): call_deferred("run")

func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = true
 g.mode = "chase"
 g.stats["chase"] = {"best": 900, "distance": 200, "treats": 4, "seconds": 21, "runs": 4}
 g.start_level()
 g.set_process(false)
 for meters in [190.0, 199.9, 200.8, 201.0]:
  g.distance = meters
  print("CHASE DISTANCE ", meters, ": ", g.pause_best_lead().strip_edges().replace("\n", " | "))
 g.distance = 200.8
 g.score = 390
 g.collected = 4
 g.elapsed = 20.0
 g.update_hud()
 g.toggle_pause()
 for i in range(8): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2055-chase-pause-%s.png" % OS.get_cmdline_user_args()[0]) == OK)
 quit()
