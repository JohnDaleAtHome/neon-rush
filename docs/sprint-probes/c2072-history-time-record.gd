extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.stats.normal = {"best":900,"distance":420,"treats":21,"seconds":101,"runs":5}
 for attempt in [[500,90],[600,101],[700,101]]:
  g.history.append({"mode":"normal","score":attempt[0],"distance":320,"treats":12,"seconds":attempt[1]})
 g.open_stats()
 for i in range(8): await process_frame
 var scroll: ScrollContainer = g.popup_stack.back().get_child(0)
 var list = scroll.get_child(0)
 for child in list.get_children():
  if child is Button and child.text == "VIEW FULL RUN HISTORY": child.pressed.emit()
  if child is OptionButton and child.get_item_text(0) == "Newest":
   child.select(4)
   child.item_selected.emit(4)
 for child in list.get_children():
  if child is Label and "Showing 3 of 3 saved runs" in child.text: print("TIME SORT: ", child.text.replace("\n", " | "))
 for i in range(8): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2072-time-record-%s.png" % OS.get_cmdline_user_args()[0]) == OK)
 quit()
