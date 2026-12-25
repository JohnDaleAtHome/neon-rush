extends SceneTree

func _init(): call_deferred("run")

func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.history = []
 for secs in [3601, 3658]:
  g.history.append({"mode":"normal","score":1200,"distance":300,"treats":5,"seconds":secs})
 g.stats = {"normal":{"best":1200,"distance":300,"treats":5,"seconds":3658,"runs":2}}
 g.open_stats()
 for i in range(5): await process_frame
 var scroll := g.popup_stack.back().get_child(0) as ScrollContainer
 var list := scroll.get_child(0) as VBoxContainer
 for n in list.get_children():
  if n is Button and n.text == "VIEW FULL RUN HISTORY": n.pressed.emit()
 var sort := list.get_children().filter(func(child): return child is OptionButton)[1] as OptionButton
 sort.select(4)
 sort.item_selected.emit(4)
 for i in range(5): await process_frame
 for n in list.get_children():
  if n is Label and "Showing 2" in n.text: print(n.text)
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2052-history-%s.png" % OS.get_cmdline_user_args()[0]) == OK)
 quit()
