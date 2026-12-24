extends SceneTree
func _init(): call_deferred("run")
func shot(path: String) -> void:
 assert(root.get_viewport().get_texture().get_image().save_png(path) == OK)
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
 for renew in [false, true]:
  g.mode = "story"
  g.level = 2
  g.pieces = g.PIECES.slice(0, 2)
  g.start_level()
  g.stop_audio()
  g.spawn_time = 999
  for i in range(48): g._process(1.0 / 60.0)
  g.banner_time = 0.0
  g.story_line_time = 0.0
  var key = InputEventKey.new()
  key.keycode = KEY_S
  key.pressed = true
  g._unhandled_key_input(key)
  for i in range(29): g._process(1.0 / 60.0)
  assert(g.slide_time > 0.0 and g.slide_time < 0.2)
  var beam = g.box(Vector3(1.4, 0.4, 1.2), Vector3(0, 1.65, -3.8), Color.WHITE)
  beam.set_meta("kind", "beam")
  beam.set_meta("lane", 1)
  g.entities.append(beam)
  if renew: g._unhandled_key_input(key)
  for i in range(35):
   g._process(1.0 / 60.0)
   if g.hearts < 3 or g.jump_scored.has(beam.get_instance_id()): break
  assert(g.running and g.hearts == (3 if renew else 2))
  if renew: assert(g.status_label.text == "CLEAN SLIDE" and g.jump_scored.has(beam.get_instance_id()))
 var list = load("res://scripts/visuals/how_to_play.gd").open(g)
 for i in range(8): await process_frame
 var sc := list.get_parent() as ScrollContainer
 var body := list.get_child(13) as Label
 assert(list.get_child(12).text == "READ THE TRACK")
 assert(("slide again before the arch reaches you" in body.text) == (args[1] == "after"))
 sc.scroll_vertical = maxi(0, int(body.position.y) + 82)
 for i in range(7): await process_frame
 shot(args[0])
 print("VERIFIED a second slide input clears an arch after an early slide, whereas the early slide alone loses a heart")
 quit()
