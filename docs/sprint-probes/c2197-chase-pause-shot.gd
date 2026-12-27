extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.options.sound = false
 g.options.motion_system = false
 g.stats["chase"] = {"best": 4200, "distance": 640, "treats": 30, "seconds": 70, "runs": 4, "closest": 4.4}
 g.mode = "chase"
 g.start_level()
 g.set_process(false)
 g.score = 2600.0
 g.distance = 512.0
 g.collected = 18
 g.elapsed = 61.0
 g.hearts = 2
 g.shadow_gap = 8.2
 g.closest_shadow_gap = 6.1
 g.toggle_pause()
 for i in range(20): await process_frame
 print("LINES ", g.message.get_line_count(), " TEXT ", g.message.text.replace("\n", " / "))
 print("PANEL ", g.panel.get_global_rect(), " VIEW ", root.get_visible_rect().size)
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2197-chase-pause-%s.png" % args[0]) == OK)
 quit()
