extends SceneTree
func _init(): call_deferred("run")
func run() -> void:
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 var args := OS.get_cmdline_user_args()
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = false
 g.options.light = true
 g.options.buttons = args[0].contains("320x568")
 for dodge in [true, false]:
  g.mode = "normal"
  g.start_level()
  g.stop_audio()
  g.spawn_time = 999
  for i in range(48): g._process(1.0 / 60.0)
  g.banner_time = 0.0
  var block = g.box(Vector3.ONE, Vector3(g.LANES[1], 0, -3.4), Color.WHITE)
  block.set_meta("kind", "low")
  block.set_meta("lane", 1)
  g.entities.append(block)
  if dodge:
   g.input_action(-1)
  else:
   var key := InputEventKey.new()
   key.keycode = KEY_W
   key.pressed = true
   g._unhandled_key_input(key)
   assert(g.velocity > 0.0)
  for i in range(50):
   g._process(1.0 / 60.0)
   if block.position.z > 1.1: break
  assert(g.running and block.position.z > 1.1)
  assert(g.jump_bonus == (0 if dodge else 20))
  if not dodge: assert(g.status_label.text == "+20 JUMP CLEAR")
 var list = load("res://scripts/visuals/how_to_play.gd").open(g)
 for i in range(8): await process_frame
 var sc := list.get_parent() as ScrollContainer
 var body := list.get_child(13) as Label
 assert(list.get_child(12).text == "READ THE TRACK")
 assert(("Switching lanes avoids the block but skips the bonus" in body.text) == (args[1] == "after"))
 sc.scroll_vertical = maxi(0, int(body.position.y) - 10)
 for i in range(7): await process_frame
 assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 print("VERIFIED dodge safely skips the bonus; the W jump in the same lane yields +20 JUMP CLEAR")
 quit()
