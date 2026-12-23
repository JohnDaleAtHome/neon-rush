extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.options.light = true
 g.gold_unlocked = false
 g.options.gold = false
 g.open_settings()
 var scroll: ScrollContainer = g.overlay_root.get_child(-1).get_child(0)
 var list = scroll.get_child(0)
 for i in range(8): await process_frame
 var gold: CheckButton
 for child in list.get_children():
  if child is CheckButton and child.text == "Gold accents (locked)": gold = child
 assert(gold != null and gold.disabled and not gold.button_pressed)
 var hint: Label = list.get_child(gold.get_index() + 1)
 scroll.scroll_vertical = int(gold.position.y) - 40
 for i in range(8): await process_frame
 assert(hint.text.begins_with("In one run:") == (args[2] == "after"), hint.text)
 assert(scroll.get_global_rect().encloses(hint.get_global_rect()))
 print("STATUS ", hint.text.replace("\n", " | "), " height=", hint.size.y)
 assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 quit()
