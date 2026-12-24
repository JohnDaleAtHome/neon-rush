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
 g.message.text = g.illustrated_menu_text()
 print("MENU=", g.message.text.replace("\n"," | "))
 print("HAS_PACE=", g.message.text.contains("It gains 1.1m a second."))
 print("HAS_HIT=", g.message.text.contains("Each lost heart draws it in 4.5m."))
 print("STALE_QUIET=", not g.message.text.contains("gains over time"))
 var args = OS.get_cmdline_user_args()
 if args.size() > 0:
  g.set_process(true)
  for i in range(4): await process_frame
  assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 quit()
