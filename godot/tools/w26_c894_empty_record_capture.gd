extends SceneTree
# Frame mixed empty and populated modes in This Browser Stats.
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.stats.clear()
 g.history.clear()
 g.totals = {"runs":3,"distance":450,"treats":14,"seconds":85}
 g.stats.normal = {"best":920,"distance":310,"treats":8,"seconds":47,"runs":3}
 g.open_stats()
 for i in range(4): await process_frame
 var sc = g.popup_stack.back().get_child(0) as ScrollContainer
 var list = sc.get_child(0)
 for child in list.get_children():
  if child is Label and child.text.begins_with("Independent records") and root.size.x > root.size.y:
   sc.scroll_vertical = int(child.position.y)
 for i in range(4): await process_frame
 await RenderingServer.frame_post_draw
 var img = root.get_viewport().get_texture().get_image()
 print("MIXED RECORD STATS scroll=", sc.scroll_vertical)
 quit(0 if img != null and img.save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
