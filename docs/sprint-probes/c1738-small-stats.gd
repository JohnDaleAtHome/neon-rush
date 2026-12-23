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
 g.gold_unlocked = false
 g.options.gold = false
 g.open_settings()
 var popup = g.overlay_root.get_child(-1)
 var scroll: ScrollContainer = popup.get_child(0)
 var list = scroll.get_child(0)
 for i in range(8): await process_frame
 var movement: CheckButton
 for child in list.get_children():
  if child is CheckButton and child.text == "Smaller run stats text": movement = child
 assert(movement != null)
 var preview: Label = list.get_node("RunStatsPreview")
 var hint: Label = list.get_child(preview.get_index() + 1)
 scroll.scroll_vertical = maxi(0, int(movement.position.y) - 35)
 for i in range(8): await process_frame
 var after := args[2] == "after"
 assert(("The same counters" in hint.text) == after, hint.text)
 assert(scroll.get_global_rect().encloses(hint.get_global_rect()), "the entire hint should be visible")
 var counters := preview.text
 movement.button_pressed = false
 assert(preview.get_theme_font_size("font_size") == 17)
 movement.button_pressed = true
 assert(preview.get_theme_font_size("font_size") == 14 and preview.text == counters)
 movement.button_pressed = false
 for i in range(4): await process_frame
 print("STATUS ", hint.text.replace("\n", " | "))
 assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 quit()
