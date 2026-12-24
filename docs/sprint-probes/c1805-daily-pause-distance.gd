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
 g.mode = "daily"
 g.stats["daily"] = {"best": 900, "distance": 240, "treats": 5, "seconds": 50, "runs": 4}
 g.start_level()
 g.set_process(false)
 g.score = 400
 g.distance = 200.0
 g.collected = 3
 g.elapsed = 41.0
 g.toggle_pause()
 var card: String = g.message.text.replace("\n"," | ")
 print("CARD=", card)
 print("HAS_DISTANCE=", card.contains("200m"))
 var args := OS.get_cmdline_user_args()
 g.set_process(true)
 for i in range(6): await process_frame
 if args.size() > 0:
  assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 quit()
