extends SceneTree
func _init(): call_deferred("run")
func find_toggle(n):
 if n is CheckButton and n.text == "Tap to jump": return n
 for c in n.get_children():
  var choice = find_toggle(c)
  if choice != null: return choice
 return null
func set_tap(g, enabled: bool):
 g.open_settings()
 var popup = g.popup_stack.back()
 var toggle = find_toggle(popup)
 assert(toggle != null)
 toggle.set_pressed_no_signal(enabled)
 toggle.toggled.emit(enabled)
 popup.queue_free()
func touch(g, pos: Vector2, pressed_: bool):
 var e := InputEventScreenTouch.new()
 e.position = pos; e.index = 0; e.pressed = pressed_
 g._input(e)
func run():
 var size = OS.get_cmdline_user_args()[0].split("x")
 root.size = Vector2i(int(size[0]),int(size[1]))
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(5): await process_frame
 g.set_process(false)
 g.mode = "story"; g.level = 0; g.options.sound = false; g.start_level()
 var view := root.get_visible_rect().size
 var center := view * 0.5
 set_tap(g, true)
 touch(g, center, true)
 var held: float = g.velocity
 touch(g, center, false)
 var released: float = g.velocity
 g.start_level()
 touch(g, Vector2(center.x,60), true)
 touch(g, Vector2(center.x,60), false)
 var hud: float = g.velocity
 touch(g, Vector2(center.x,view.y-50), true)
 touch(g, Vector2(center.x,view.y-50), false)
 var bottom: float = g.velocity
 set_tap(g, false)
 touch(g, center, true)
 touch(g, center, false)
 var tap_off: float = g.velocity
 touch(g, center, true)
 var e := InputEventScreenDrag.new()
 e.index = 0; e.position = center + Vector2(0,-60)
 g._input(e)
 touch(g, e.position, false)
 var swipe_off: float = g.velocity
 print("TAP GUIDE view=", view, " held/released/HUD/bottom/tap off/swipe off=", [held,released,hud,bottom,tap_off,swipe_off])
 quit(0 if held == 0 and released > 0 and hud == 0 and bottom == 0 and tap_off == 0 and swipe_off == released else 1)
