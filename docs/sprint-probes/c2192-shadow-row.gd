extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.options.sound = false
 g.options.motion_system = false
 g.mode = "chase"
 g.start_level()
 g.set_process(false)
 g.distance = 212.0
 g.score = 980
 g.collected = 6
 g.shadow_gap = float(args[1])
 g.hearts = 3
 g._process(0.02)
 for i in range(2): await process_frame
 print("LINE ", g.hud.text.split("\n")[-1])
 print("HUD_RECT ", g.hud.get_global_rect(), " PAUSE_RECT ", g.pause_button.get_global_rect())
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2192-shadowrow-%s.png" % args[0]) == OK)
 quit()
