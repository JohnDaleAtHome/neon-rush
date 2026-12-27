extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.options.sound = false
 g.mode = "story"
 g.level = 0
 g.start_level()
 g.score = 382.0
 g.distance = 191.0
 g.collected = 5
 g.dew = g.MEADOW_DEW_GOAL
 g.elapsed = 27.0
 g.hearts = 3
 for i in range(30):
  await process_frame
  if g.message.text.contains("CLEARED"): break
 print("WORDS %s" % g.message.text.replace("\n"," | "))
 print("LINES %d" % g.message.get_line_count())
 await RenderingServer.frame_post_draw
 var path := "/downloads/c2206-story-clear-%s.png" % args[0]
 assert(root.get_texture().get_image().save_png(path) == OK)
 print("SHOT %s" % path)
 quit()
