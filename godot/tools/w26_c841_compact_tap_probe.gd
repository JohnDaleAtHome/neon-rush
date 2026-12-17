extends SceneTree
# Exercise actual touch press/release events in compact and tall layouts.
var fails := 0
func _init(): call_deferred("run")
func check(label, condition):
 print(("PASS " if condition else "FAIL ") + label)
 if not condition: fails += 1
func tap(g, position: Vector2, canceled := false) -> float:
 g.velocity = 0.0
 g.jump_buffer = 0.0
 for down in [true, false]:
  var event := InputEventScreenTouch.new()
  event.position = position
  event.pressed = down
  event.canceled = canceled and not down
  g._input(event)
 return g.velocity
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for frame in range(6): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.tap = true
 g.mode = "normal"
 for compact in [true, false]:
  root.size = Vector2i(844, 390) if compact else Vector2i(390, 844)
  g.configure_window()
  await process_frame
  var size = root.get_visible_rect().size
  print("TAP viewport=", size)
  check("requested layout is active", (size.y < 650) == compact)
  g.start_level()
  g.stop_audio()
  var center: Vector2 = size / 2.0
  check("center of play area jumps", tap(g, center) == 9.0)
  check("HUD does not jump", tap(g, Vector2(center.x, 155.0)) == 0.0)
  check("bottom control area does not jump on its own", tap(g, Vector2(center.x, size.y - 60.0)) == 0.0)
  check("canceled center touch never jumps", tap(g, center, true) == 0.0)
  g.options.tap = false
  check("disabled tap setting wins", tap(g, center) == 0.0)
  g.options.tap = true
  if compact:
   g.story_back.show()
   g.story_back.position = center - Vector2(20, 15)
   g.story_back.size = Vector2(40, 30)
   check("compact caption remains excluded", tap(g, center) == 0.0)
   check("same-height track beside the caption jumps", tap(g, center + Vector2(60, 0)) == 9.0)
 quit(fails)
