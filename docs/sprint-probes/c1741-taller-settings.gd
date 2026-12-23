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
  if child is CheckButton and child.text == "Taller touch buttons": movement = child
 assert(movement != null)
 var hint: Label = list.get_child(movement.get_index() + 1)
 scroll.scroll_vertical = maxi(0, int(movement.position.y) - 35)
 for i in range(8): await process_frame
 var after := args[2] == "after"
 assert(("not wider" in hint.text) == after, hint.text)
 assert(scroll.get_global_rect().encloses(hint.get_global_rect()), "the entire hint should be visible")
 print("STATUS ", hint.text.replace("\n", " | "))
 assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 g.set_process(false)
 g.mode = "story"
 g.level = 5
 g.start_level(false)
 for show_movement in [true, false]:
  g.options.buttons = show_movement
  var sizes: Array[Vector2] = []
  for tall in [false, true]:
   g.options.large = tall
   g.apply_options()
   for frame in range(4): await process_frame
   var fire: Button = g.controls.get_child(4)
   assert(fire.is_visible_in_tree())
   sizes.append(fire.size)
  assert(is_equal_approx(sizes[0].x, sizes[1].x) and sizes[0].y < sizes[1].y, str(sizes))
  print("VERIFIED FIRE movement buttons ", show_movement, " sizes ", sizes)
 quit()
