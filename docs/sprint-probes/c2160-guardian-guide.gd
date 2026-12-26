extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var after := args[0] == "after"
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 var list: VBoxContainer = load("res://scripts/visuals/how_to_play.gd").open(g)
 for i in range(6): await process_frame
 var jump := list.get_child(2) as OptionButton
 var section := -1
 for i in range(jump.item_count):
  if jump.get_item_text(i) == "GUARDIAN FIGHTS": section = i
 assert(section > 0)
 jump.select(section)
 jump.item_selected.emit(section)
 for i in range(6): await process_frame
 var heading := list.get_children().filter(func(c): return c is Label and c.text == "GUARDIAN FIGHTS")[0] as Label
 var body := list.get_child(heading.get_index() + 1) as Label
 assert(heading.has_focus() and jump.selected == 0)
 assert(("FINISH LINING UP means you are still moving into position." in body.text) == after)
 assert("After two hits in one opening, WAIT FOR OPENING" in body.text and "The shot must reach the Guardian before the shield closes." in body.text)
 assert((list.get_parent() as ScrollContainer).get_global_rect().intersects(heading.get_global_rect()))
 print("Guardian guide: ", body.text.get_slice("\n", 0))
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2160-guardian-guide-%s-%s.png" % [args[0], args[1]]) == OK)
 quit()
