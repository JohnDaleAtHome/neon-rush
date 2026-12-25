extends SceneTree
# C2047: the story clear card named the chapter just finished, never the next.
# Usage: -- before | after
func _init(): call_deferred("run")
func run():
 var args: PackedStringArray = OS.get_cmdline_user_args()
 var tag: String = args[0]
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.options.sound = false
 g.options.stars = false
 for case in [[0, "meadow"], [4, "comet"]]:
  g.mode = "story"
  g.level = int(case[0])
  g.pieces = []
  g.start_level()
  for i in range(20):
   g.guard = 99.0
   await process_frame
  if int(case[0]) == 0: g.dew = 6
  else: g.elapsed = 28.0
  for i in range(12):
   g.guard = 99.0
   await process_frame
  await RenderingServer.frame_post_draw
  assert(root.get_texture().get_image().save_png("/downloads/c2047-clear-%s-%s.png" % [tag, case[1]]) == OK)
  print(tag, ": ", case[1], ": ", str(g.message.text).replace("\n", " | "))
  g.pending_advance = false
  g.start_level()
  for i in range(4): await process_frame
 quit()
