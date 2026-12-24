extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(6): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion = true
 g.options.light = false
 g.stats["story"] = {"best": 0, "distance": 0, "treats": 0, "seconds": 0, "runs": 0}
 g.mode = "story"
 g.level = 4
 g.pieces = g.PIECES.slice(0, 4)
 g.start_level()
 g.elapsed = 14.0
 g.shadow_gap = 4.2
 g.hearts = 2
 g.score = 320
 g.toggle_pause()
 print("CARD=", g.message.text.replace("\n"," | "))
 print("HAS_SCORE=", g.message.text.contains("320 pts"))
 print("HAS_PIECE=", g.message.text.contains("to Eclipse Key"))
 print("HAS_TIME=", g.message.text.contains("Time 14s"))
 g.toggle_pause()
 g.score = 1
 g.toggle_pause()
 print("SINGULAR=", g.message.text.contains("1 pt ·"))
 var args = OS.get_cmdline_user_args()
 if args.size() > 0:
  g.toggle_pause()
  g.score = 320
  g.toggle_pause()
  for i in range(4): await process_frame
  assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 quit()
