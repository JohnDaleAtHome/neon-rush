extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false; g.options.motion = true; g.options.light = false
 root.size = Vector2i(1082, 500)
 for i in range(6): await process_frame
 var args = OS.get_cmdline_user_args()
 if args.size() > 0:
  assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 var bad := []
 for c in g.panel.get_children():
  if c is Control and c.visible and c.get_global_rect().end.y > root.get_visible_rect().size.y + 0.5:
   bad.append("%s end=%.0f" % [String(c.name), c.get_global_rect().end.y])
 print("ART=", is_instance_valid(g.opening_card) and g.opening_card.visible, " msg_lines=", g.message.get_line_count(), " msg_y=", g.message.position.y, " msg_h=", g.message.size.y)
 print("MENU panel_top=", g.panel.position.y, " panel_h=", g.panel.get_combined_minimum_size().y, " screen=", root.get_visible_rect().size, " bad=", bad)
 print("MSG=", g.message.text.replace("\n", " | "))
 quit()
