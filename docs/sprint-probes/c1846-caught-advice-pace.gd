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
 g.mode = "chase"
 g.start_level()
 g.spawn_time = 999.0
 g.score = 380; g.distance = 96.0; g.collected = 4; g.elapsed = 19.0
 # A catch at full hearts is the case whose advice named no rate.
 g.shadow_gap = 2.0
 g.hearts = 3
 g._process(0.01)
 print("CARD=", g.message.text.replace("\n"," | "))
 print("HAS_PACE=", g.message.text.contains("Shadow gains 1.1m a second. Grab treats."))
 print("STALE_QUIET=", not g.message.text.contains("gains over time"))
 var args = OS.get_cmdline_user_args()
 if args.size() > 0:
  g.set_process(true)
  for i in range(6): await process_frame
  assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 quit()
