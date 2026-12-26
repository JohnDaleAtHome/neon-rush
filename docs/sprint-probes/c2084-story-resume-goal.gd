extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = true
 g.mode = "story"
 g.level = 2
 g.pieces = ["Moon Dew Vial", "Silver Lantern"]
 g.stats["story"] = {"best": 4321, "runs": 9}
 g.return_menu()
 print("CARD: ", g.message.text.replace("\n", " | "))
 for i in range(10): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2084-resume-goal-%s.png" % OS.get_cmdline_user_args()[0]) == OK)
 g.level = 5
 g.return_menu()
 print("GUARDIAN CARD: ", g.message.text.replace("\n", " | "))
 quit()
