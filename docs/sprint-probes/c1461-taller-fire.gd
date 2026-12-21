extends SceneTree
func _init(): call_deferred("run")
func find_toggle(n):
 if n is CheckButton and n.text == "Taller touch buttons": return n
 for c in n.get_children():
  var r = find_toggle(c)
  if r != null: return r
 return null
func run():
 var size = OS.get_cmdline_user_args()[0]
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(5): await process_frame
 g.set_process(false)
 g.options.light = true; g.options.sound = false; g.options.buttons = false; g.options.large = false
 g.mode = "story"; g.level = 5; g.pieces = g.PIECES.duplicate(); g.start_level()
 g.spawn_time = 999.0
 # Wait out the opening banners with fixed steps before comparing the buttons.
 for i in range(450): g._process(1.0/60.0)
 g.update_hud()
 for i in range(5): await process_frame
 assert(g.controls.visible and g.fire_button.visible)
 for c in g.controls.get_children():
  assert(not c.visible or c == g.fire_button)
 var before: Rect2 = g.fire_button.get_global_rect()
 assert(root.get_viewport().get_texture().get_image().save_png("/downloads/c1461-fire-%s-standard.png" % size) == OK)
 g.open_settings()
 var popup = g.popup_stack.back()
 var toggle = find_toggle(popup)
 assert(toggle != null and not toggle.button_pressed)
 toggle.button_pressed = true
 popup.queue_free()
 for i in range(6): await process_frame
 assert(g.controls.visible and g.fire_button.visible and not g.options.buttons)
 var after: Rect2 = g.fire_button.get_global_rect()
 assert(after.size.y > before.size.y and root.get_visible_rect().encloses(after))
 assert(root.get_viewport().get_texture().get_image().save_png("/downloads/c1461-fire-%s-taller.png" % size) == OK)
 print("FIRE size=", size, " before=", before, " after=", after)
 quit()
