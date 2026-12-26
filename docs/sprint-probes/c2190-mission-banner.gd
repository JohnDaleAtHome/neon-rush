extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion_system = false
 g.mode = "mission"
 g.start_level()
 for i in range(8): await process_frame
 print("BANNER ", g.message.text.replace("\n", " / "), " lines=", g.message.text.count("\n") + 1)
 print("RECT ", g.message.get_global_rect())
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2190-mission-banner-%s-%s.png" % [args[0], args[1]]) == OK)
 quit()
