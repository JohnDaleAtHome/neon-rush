extends SceneTree

func _init(): call_deferred("run")

func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.options.sound = false
 g.set_process(false)
 g.history = [{"mode":"normal","score":850,"distance":231,"treats":3,"seconds":54}, {"mode":"normal","score":640,"distance":208,"treats":2,"seconds":49}]
 g.open_stats()
 for i in range(6): await process_frame
 var sc: ScrollContainer = g.popup_stack.back().get_child(0)
 for node in sc.get_child(0).get_children():
  if not node is HBoxContainer or not node.get_child(0) is Button or node.get_child(0).text != "EXPORT JSON": continue
  node.get_child(1).pressed.emit()
  var status: Label = node.get_parent().get_child(node.get_index() + 1)
  for i in range(4): await process_frame
  sc.scroll_vertical = maxi(0, int(node.position.y) - 140)
  print("EXPORT: ", status.text.replace("\n", " | "))
  break
 for i in range(8): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2054-export-%s.png" % OS.get_cmdline_user_args()[0]) == OK)
 quit()
