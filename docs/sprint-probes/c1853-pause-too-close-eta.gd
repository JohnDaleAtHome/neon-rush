extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion = true
 g.options.light = false
 g.stats["chase"] = {"best": 1240, "distance": 350, "treats": 40, "seconds": 600, "runs": 5}
 g.mode = "chase"
 g.start_level()
 g.spawn_time = 999.0
 for gap in [13.5, 9.0, 6.6]:
  g.shadow_gap = gap
  g._process(0.001)
  g.toggle_pause()
  print("GAP=", gap, " CARD=", g.message.text.replace("\n", " | "))
  g.toggle_pause()
 g.shadow_gap = 9.0
 g._process(0.001)
 g.toggle_pause()
 print("ETA_9=", g.message.text.contains("TOO CLOSE in 2.7s · a treat buys 1.4m."))
 g.toggle_pause()
 g.shadow_gap = 15.0
 g._process(0.001)
 g.toggle_pause()
 print("SAFE_QUIET=", not g.message.text.contains("TOO CLOSE in"))
 g.toggle_pause()
 g.shadow_gap = 4.0
 g._process(0.001)
 g.toggle_pause()
 print("CLOSE_NO_ETA=", not g.message.text.contains("TOO CLOSE in") and g.message.text.contains("2 more treats to clear TOO CLOSE."))
 g.toggle_pause()
 var args = OS.get_cmdline_user_args()
 if args.size() > 0:
  g.score = 820; g.distance = 240.0; g.collected = 7; g.elapsed = 52.0
  g.shadow_gap = 9.0
  g._process(0.001)
  g.toggle_pause()
  g.set_process(true)
  for i in range(6): await process_frame
  assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 quit()
