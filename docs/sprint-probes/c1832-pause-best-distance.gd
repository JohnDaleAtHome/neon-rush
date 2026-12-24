extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.reduced_motion = true
 g.mode = "chase"
 g.start_level()
 g.spawn_time = 999.0
 g.stats["chase"] = {"best": 900, "distance": 200, "runs": 4}
 g.score = 400
 g.distance = 190.0
 g.collected = 4
 g.elapsed = 20.0
 g.shadow_gap = 12.0
 g._process(0.01)
 g.toggle_pause()
 print("CLOSE=", g.message.text.replace("\n"," | "))
 print("HAS_LEAD=", g.message.text.contains("10m to beat best distance."))
 g.toggle_pause()
 g.distance = 30.0
 g._process(0.01)
 g.toggle_pause()
 print("FAR=", g.message.text.replace("\n"," | "))
 print("HAS_FAR=", g.message.text.contains("Best distance 200m."))
 g.toggle_pause()
 g.distance = 240.0
 g._process(0.01)
 g.toggle_pause()
 print("RECORD=", g.message.text.replace("\n"," | "))
 print("HAS_REC=", g.message.text.contains("Distance record · best 200m."))
 var args = OS.get_cmdline_user_args()
 if args.size() > 0:
  g.toggle_pause()
  g.distance = 190.0
  g._process(0.01)
  g.toggle_pause()
  g.set_process(true)
  for i in range(6): await process_frame
  assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 quit()
