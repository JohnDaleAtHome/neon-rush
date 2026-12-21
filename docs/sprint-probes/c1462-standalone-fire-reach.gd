extends SceneTree
func _init(): call_deferred("run")
func find_hand(n):
 if n is OptionButton and n.item_count == 3 and n.get_item_text(0) == "Touch buttons: centered": return n
 for c in n.get_children():
  var r = find_hand(c)
  if r != null: return r
 return null
func run():
 var size = OS.get_cmdline_user_args()[0]
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(5): await process_frame
 g.set_process(false)
 g.options.light = true; g.options.sound = false; g.options.buttons = false
 g.options.large = false; g.options.hand = "center"
 g.mode = "story"; g.level = 5; g.pieces = g.PIECES.duplicate(); g.start_level()
 g.spawn_time = 999.0
 for i in range(450): g._process(1.0/60.0)
 g.update_hud()
 for i in range(5): await process_frame
 var view = root.get_visible_rect()
 var centers: Array[float] = []
 for choice in [0,1,2]:
  g.open_settings()
  var popup = g.popup_stack.back()
  var hand = find_hand(popup)
  assert(hand != null)
  hand.select(choice)
  hand.item_selected.emit(choice)
  popup.queue_free()
  for i in range(6): await process_frame
  assert(g.controls.visible and g.fire_button.visible and not g.options.buttons)
  for c in g.controls.get_children(): assert(not c.visible or c == g.fire_button)
  var rect: Rect2 = g.fire_button.get_global_rect()
  assert(view.encloses(rect))
  centers.append(rect.get_center().x/view.size.x)
  if choice != 0:
   assert(root.get_viewport().get_texture().get_image().save_png("/downloads/c1462-fire-%s-%s.png" % [size, g.options.hand]) == OK)
 assert(is_equal_approx(centers[0],0.5) and centers[1]<0.2 and centers[2]>0.8)
 print("FIRE REACH size=", size, " normalized center/left/right=", centers)
 quit()
