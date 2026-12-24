extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.reduced_motion = true
 g.mode = "story"
 g.level = 4
 g.pieces = g.PIECES.slice(0, 4)
 g.start_level()
 g.spawn_time = 999.0
 g.elapsed = 24.0
 g.shadow_gap = 12.0
 g._process(0.01)
 g.toggle_pause()
 print("CARD=", g.message.text.replace("\n"," | "))
 print("HAS_OFFER=", g.message.text.contains("4s to offer a mochi"))
 var args = OS.get_cmdline_user_args()
 if args.size() > 0:
  g.set_process(true)
  for i in range(4): await process_frame
  assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 quit()
