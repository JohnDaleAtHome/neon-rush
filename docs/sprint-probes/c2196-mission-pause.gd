extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.options.sound = false
 g.options.motion_system = false
 g.stats["mission"] = {"best": 900, "distance": 640, "treats": 22, "runs": 4, "seconds": 130, "completions": 1, "fastest": 95}
 g.mode = "mission"
 g.start_level()
 g.set_process(false)
 g.score = 400.0
 g.elapsed = 40.0
 g.hearts = 2
 g.toggle_pause()
 for i in range(20): await process_frame
 print("LINES ", g.message.get_line_count(), " TEXT ", g.message.text.replace("\n", " / "))
 print("PANEL ", g.panel.get_global_rect(), " VIEW ", root.get_visible_rect().size)
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2196-mission-pause-%s.png" % args[0]) == OK)
 quit()
