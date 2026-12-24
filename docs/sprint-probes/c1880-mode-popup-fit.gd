extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false; g.options.motion = true; g.options.light = false
 root.size = Vector2i(1082, 500)
 for i in range(4): await process_frame
 var pm: PopupMenu = g.mode_select.get_popup()
 g.mode_select.show_popup()
 for i in range(8): await process_frame
 print("POPUP pos=", pm.position, " size=", pm.size, " bottom=", pm.position.y + pm.size.y, " screen_h=", root.get_visible_rect().size.y, " visible=", pm.visible)
 quit()
