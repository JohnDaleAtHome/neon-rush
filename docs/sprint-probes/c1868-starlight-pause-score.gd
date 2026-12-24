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
 g.options.buttons = true
 g.mode = "story"
 g.level = 5
 g.finale = true
 g.finale_stars = 1
 g.score = 245
 g.star_storm.age = 0.0
 print("CARD=", g.pause_guardian_summary().replace("\n"," | "))
 print("HAS_SCORE=", g.pause_guardian_summary().contains("245 pts"))
 print("HAS_STARS=", g.pause_guardian_summary().contains("1 star caught"))
 print("HAS_BONUS=", g.pause_guardian_summary().contains("+10 bonus pts"))
 g.score = 1
 print("SINGULAR=", g.pause_guardian_summary().contains("1 pt ·"))
 g.score = 245
 g.running = true
 g.paused = false
 g.toggle_pause()
 print("SHOWN=", g.paused)
 var args = OS.get_cmdline_user_args()
 if args.size() > 0:
  for i in range(6): await process_frame
  assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 quit()
