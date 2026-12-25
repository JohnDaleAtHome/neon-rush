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
 g.stats["chase"] = {"best": 3500, "distance": 200, "treats": 10, "seconds": 30, "runs": 4}
 g.start_level()
 g.set_process(false)
 g.distance = 241.7
 g.score = 1010
 g.collected = 2
 g.elapsed = 20.0
 g.update_hud()
 g.toggle_pause()
 g.request_discard("restart")
 print("DISCARD: ", g.message.text.replace("\n", " | "))
 assert(int(g.stats.chase.distance) == 200)
 for i in range(8): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2058-discard-%s.png" % OS.get_cmdline_user_args()[0]) == OK)
 g.request_discard("restart")
 assert(int(g.stats.chase.distance) == 241 and int(g.stats.chase.runs) == 5)
 print("DISCARD: committed 241m on restart, recorded one attempt")
 quit()
