extends SceneTree

func _init(): call_deferred("run")

func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = true
 g.mode = "chase"
 g.stats["chase"] = {"best":4200,"distance":640,"treats":30,"seconds":70,"runs":4}
 g.start_level()
 g.set_process(false)
 g.distance = 640.8
 g.score = 2600
 g.collected = 5
 g.elapsed = 65
 g.finish_run("The Shadow caught up.", "CAUGHT")
 print(g.message.text.replace("\n", " | "))
 for frame in range(8): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2053-distance-tie-%s.png" % OS.get_cmdline_user_args()[0]) == OK)
 quit()
