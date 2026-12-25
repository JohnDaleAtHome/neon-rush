extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(6): await process_frame
 g.set_process(false)
 root.size = Vector2i(844, 390)
 for i in range(4): await process_frame
 g.open_settings()
 var list: VBoxContainer = load("res://scripts/visuals/how_to_play.gd").open(g)
 for i in range(4): await process_frame
 var jump := list.get_child(2) as OptionButton
 assert(jump.get_item_text(2) == "TOUCH")
 jump.grab_focus()
 await process_frame
 jump.get_popup().index_pressed.emit(2)
 for i in range(4): await process_frame
 var scroll := list.get_parent() as ScrollContainer
 var heading := list.get_child(5) as Label
 var owner := root.gui_get_focus_owner()
 var tag := OS.get_cmdline_user_args()[0]
 print("Scroll y=",scroll.scroll_vertical," heading onscreen=",scroll.get_global_rect().encloses(heading.get_global_rect())," owner=",owner.text," owner onscreen=",scroll.get_global_rect().encloses(owner.get_global_rect()))
 assert(owner == (jump if tag == "before" else heading))
 assert(scroll.get_global_rect().encloses(owner.get_global_rect()) == (tag == "after"))
 await RenderingServer.frame_post_draw
 root.get_texture().get_image().save_png("/downloads/c1985-help-jump-%s.png" % tag)
 quit()
