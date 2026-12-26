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
 g.start_level()
 g.set_process(false)
 g.distance = 96.0
 g.score = 640
 g.elapsed = 11.0
 g.hearts = 1
 g.guard = 0
 g.last_hit_kind = "low"
 g.hurt()
 print("FAIL CARD: ", g.message.text.replace("\n", " | "))
 for i in range(14): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2081-story-fail-%s.png" % OS.get_cmdline_user_args()[0]) == OK)
 g.start_level()
 g.set_process(false)
 g.distance = 210.0
 g.score = 1500
 g.elapsed = 24.4
 g.hearts = 1
 g.guard = 0
 g.last_hit_kind = "low"
 g.hurt()
 print("NEAR CARD: ", g.message.text.replace("\n", " | "))
 quit()
