extends SceneTree

func _init(): call_deferred("run")

func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.history = [{"mode":"normal","score":1200,"distance":300,"treats":5,"seconds":40}]
 g.stats = {"hard":{"best":5000,"distance":600,"treats":20,"seconds":85,"runs":7}}
 g.open_stats()
 for i in range(5): await process_frame
 var scroll := g.popup_stack.back().get_child(0) as ScrollContainer
 var list := scroll.get_child(0) as VBoxContainer
 for n in list.get_children():
  if n is Button and n.text == "VIEW FULL RUN HISTORY": n.pressed.emit()
 var filter := list.get_children().filter(func(child): return child is OptionButton)[0] as OptionButton
 filter.select(g.mode_names.find("hard") + 1)
 filter.item_selected.emit(filter.selected)
 for i in range(5): await process_frame
 for n in list.get_children():
  if n is Label and "No " in n.text and "RUSH" in n.text and n.text.length() < 160: print(n.text)
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2050-history-%s.png" % OS.get_cmdline_user_args()[0]) == OK)
 quit()
