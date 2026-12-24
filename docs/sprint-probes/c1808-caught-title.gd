extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.reduced_motion = true
 g.options.light = false
 g.mode = "chase"
 g.stats["chase"] = {"best": 520, "distance": 160, "treats": 8, "seconds": 44, "runs": 3}
 g.start_level()
 g.set_process(false)
 g.spawn_time = 999.0
 g.score = 430; g.distance = 128.0; g.collected = 7; g.elapsed = 47.0; g.hearts = 2
 g.shield = true
 g.shadow_gap = 2.5
 g._process(0.01)
 var card: String = g.message.text
 print("TITLE=", card.split("\n")[0])
 print("CARD=", card.replace("\n"," | "))
 print("RETRY=", g.action.text)
 var args := OS.get_cmdline_user_args()
 if args.size() > 0:
  g.set_process(true)
  for i in range(6): await process_frame
  assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 quit()
