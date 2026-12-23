extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.options.sound = false
 g.options.light = true
 g.options.motion_system = false
 g.options.motion = true
 g.gold_unlocked = true
 g.options.gold = true
 g.options.color = "mint"
 g.options.shape = "sphere" if args[1] == "exit" else "diamond"
 g.apply_options()
 g.open_settings()
 var popup = g.overlay_root.get_child(-1)
 var scroll: ScrollContainer = popup.get_child(0)
 var list = scroll.get_child(0)
 for i in range(8): await process_frame
 scroll.scroll_vertical = int(scroll.get_v_scroll_bar().max_value)
 for i in range(8): await process_frame
 var hint: Label = list.get_node("GoldTintNote")
 var after := args[2] == "after"
 assert(("stays selected" in hint.text) == after, hint.text)
 assert(scroll.get_global_rect().encloses(hint.get_global_rect()), "the entire hint should be visible")
 assert(hint.visible and g.options.color == "mint" and g.options.gold)
 print("STATUS ", hint.text)
 assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 quit()
