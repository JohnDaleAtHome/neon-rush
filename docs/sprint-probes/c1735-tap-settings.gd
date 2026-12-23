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
  if child is CheckButton and child.text == "Tap to jump": movement = child
 assert(movement != null)
 var hint: Label = list.get_child(movement.get_index() + 1)
 scroll.scroll_vertical = maxi(0, int(movement.position.y) - 35)
 for i in range(8): await process_frame
 var after := args[2] == "after"
 assert(("jump on release" in hint.text) == after, hint.text)
 assert(scroll.get_global_rect().encloses(hint.get_global_rect()), "the entire hint should be visible")
 assert(g.options.tap == movement.button_pressed)
 var size = root.get_visible_rect().size
 for x in [size.x * 0.15, size.x * 0.85]:
  assert(g.tap_in_play_area(Vector2(x, size.y * 0.53)))
  assert(not g.tap_in_play_area(Vector2(x, 20)))
  assert(not g.tap_in_play_area(Vector2(x, size.y - 20)))
 print("STATUS ", hint.text.replace("\n", " | "))
 assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 quit()
