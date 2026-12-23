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
 var movement: OptionButton
 for child in list.get_children():
  if child is OptionButton and child.get_item_text(0) in ["Touch buttons: centered", "Button position: centered"]: movement = child
 assert(movement != null)
 var hint: Label = list.get_child(movement.get_index() + 1)
 scroll.scroll_vertical = maxi(0, int(movement.position.y) - 35)
 for i in range(8): await process_frame
 var after := args[2] == "after"
 assert(("FIRE follows" in hint.text) == after, hint.text)
 assert((movement.get_item_text(0) == "Button position: centered") == after)
 assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 assert(scroll.get_global_rect().encloses(hint.get_global_rect()), "the entire hint should be visible")
 assert(g.options.hand == "center" and movement.selected == 0)
 var width = root.get_visible_rect().size.x
 var full_row: Array[float] = []
 var fire_only: Array[float] = []
 g.mode = "story"
 g.level = 5
 for hand in ["left", "center", "right"]:
  g.options.hand = hand
  g.options.buttons = true
  g.adapt_layout()
  full_row.append((g.controls.offset_left + g.controls.offset_right) / 2.0)
  g.options.buttons = false
  g.adapt_layout()
  fire_only.append((g.controls.offset_left + g.controls.offset_right) / 2.0)
 assert(is_equal_approx(full_row[0], full_row[2]) == (width <= 376))
 assert(fire_only[0] < fire_only[1] and fire_only[1] < fire_only[2])
 print("VERIFIED movement centers ", full_row, "; FIRE centers ", fire_only)
 print("STATUS ", hint.text.replace("\n", " | "))
 quit()
