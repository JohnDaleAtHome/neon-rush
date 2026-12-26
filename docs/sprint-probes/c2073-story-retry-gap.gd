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
 g.level = 1
 g.pieces = g.PIECES.slice(0, 1)
 g.start_level()
 g.set_process(false)
 g.elapsed = 23.26
 g.guard = 0.0
 g.hearts = 1
 g.last_hit_kind = "tall"
 g.hurt()
 print("RETRY GAP: ", g.message.text.replace("\n", " | "))
 g.set_process(true)
 for i in range(30): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2073-story-retry-gap-%s.png" % OS.get_cmdline_user_args()[0]) == OK)
 quit()
