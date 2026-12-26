extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.mode = "normal"
 g.stats.normal = {"best":1000,"distance":240,"treats":20,"seconds":30,"runs":2}
 g.start_level()
 g.distance = 227.2
 g.score = 500.0
 g.update_hud()
 g.toggle_pause()
 g.set_process(true)
 print("TAPE CUE: ", g.pause_tape_line().strip_edges())
 for i in range(30): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2065-tape-remaining-%s.png" % OS.get_cmdline_user_args()[0]) == OK)
 quit()
