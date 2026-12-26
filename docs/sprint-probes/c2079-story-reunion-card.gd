extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = true
 g.stats["story"] = {"best": 4321, "runs": 9, "reunions": 1}
 g.stats.story_level = 0
 g.level = 0
 g.mode = "story"
 g.return_menu()
 print("CARD: ", g.message.text.replace("\n", " | "), " || action=", g.action.text)
 for i in range(10): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2079-story-reunion-%s.png" % OS.get_cmdline_user_args()[0]) == OK)
 quit()
