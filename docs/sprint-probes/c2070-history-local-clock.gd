extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 var today: String = g.daily_date()
 g.history = [{"mode":"normal","score":250,"distance":123,"treats":5,"seconds":45,"completed_at":today+"T09:20:14"}, {"mode":"normal","score":250,"distance":123,"treats":5,"seconds":45,"completed_at":today+"T08:57:07"}]
 g.open_stats()
 for i in range(8): await process_frame
 var scroll: ScrollContainer = g.popup_stack.back().get_child(0)
 var list = scroll.get_child(0)
 for child in list.get_children():
  if child is Button and child.text == "VIEW FULL RUN HISTORY": child.pressed.emit()
  if child is Label and "Showing 2 of 2 saved runs" in child.text:
   print("HISTORY CLOCK: ", child.text.replace("\n", " | "))
 for i in range(8): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2070-history-clock-%s.png" % OS.get_cmdline_user_args()[0]) == OK)
 quit()
