extends SceneTree
func _init(): call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.guides = false
 g.apply_options()
 assert(not g.lane_guides[0].visible)
 g.options.guides = true
 g.apply_options()
 assert(g.lane_guides[0].visible)
 for hand in ["left","center","right"]:
  g.options.hand = hand
  g.apply_options()
  assert(g.controls.offset_left >= 0 and g.controls.offset_right <= g.get_viewport().get_visible_rect().size.x)
 g.open_settings()
 await process_frame
 var note = g.popup_stack.back().find_child("HandPositionNote", true, false)
 assert(is_instance_valid(note))
 for viewport_size in [Vector2i(390, 844), Vector2i(844, 390)]:
  root.size = viewport_size
  await process_frame
  await process_frame
  var narrow: bool = viewport_size.x == 390
  assert(("Movement buttons have little room to shift here" in note.text) == narrow, note.text)
  assert(("Bring buttons to either side" in note.text) != narrow, note.text)
  g.options.hand = "left"
  g.adapt_layout()
  var left: float = g.controls.offset_left
  g.options.hand = "right"
  g.adapt_layout()
  assert((absf(left - g.controls.offset_left) < 48.0) == narrow)
 g.options.hand = "center"
 g.options.guides = false
 g.save_options()
 print("PASS lane guides visibility and all handed control bounds")
 g.queue_free()
 await process_frame
 quit()
