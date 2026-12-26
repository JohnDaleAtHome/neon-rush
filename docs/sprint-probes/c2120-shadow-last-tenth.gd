extends SceneTree
func _init(): call_deferred("run")
func shot(args, kind: String):
 for i in range(4): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2120-shadow-tenth-%s-%s-%s.png" % [args[0],args[1],kind]) == OK)
func run():
 var args := OS.get_cmdline_user_args()
 var after := args[0] == "after"
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = true
 g.mode = "chase"
 g.start_level()
 g.spawn_time = 999.0
 g.banner_time = 0.002
 g.elapsed = 20.0
 g.distance = 180.0
 g.score = 360.0
 g.shadow_gap = 6.031
 g._process(0.01)
 assert(is_equal_approx(g.shadow_gap, 6.02) and g.running)
 assert(g.hud.text.ends_with("Shadow 6.0m back · closes in <0.1s" if after else "Shadow 6.0m back"))
 print("Gap=", g.shadow_gap, " live=", g.hud.text.split("\n")[-1])
 await shot(args, "live")
 g.toggle_pause()
 assert(("TOO CLOSE in <0.1s" if after else "TOO CLOSE in 0.0s") in g.message.text)
 g.summary_page_key(KEY_END)
 print("Paused=", g.pause_shadow_advice().strip_edges(), " gap=", g.shadow_gap)
 await shot(args, "pause")
 g._process(0.05)
 assert(is_equal_approx(g.shadow_gap, 6.02))
 g.toggle_pause()
 g._process(0.05)
 assert(is_equal_approx(g.shadow_gap, 5.965) and g.running and "TOO CLOSE! 1 treat" in g.hud.text)
 print("Resumed gap=", g.shadow_gap, " live=",g.hud.text.split("\n")[-1])
 quit()
