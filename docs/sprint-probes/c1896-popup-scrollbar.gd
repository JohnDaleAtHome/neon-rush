extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(6): await process_frame
 g.set_process(false)
 g.options.sound = false; g.options.motion = true; g.options.light = false
 root.size = Vector2i(1082, 500)
 for i in range(3): await process_frame
 var help = load("res://scripts/visuals/how_to_play.gd")
 var list = help.open(g)
 for i in range(6): await process_frame
 var scroll = list.get_parent() as ScrollContainer
 var bar = scroll.get_v_scroll_bar()
 print("BAR visible=", bar.visible, " width=", bar.size.x, " range=", bar.max_value - bar.page)
 var args = OS.get_cmdline_user_args()
 if args.size() > 0:
  assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 quit()
