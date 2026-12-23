extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.options.sound = false
 g.options.light = true
 g.mode = "story"
 g.set_process(false)
 var labels := ["LIFT SILVER LANTERN", "HELP THE FIREFLY", "SPEAK KINDLY TO THE TURTLE", "OFFER A MOCHI"]
 for chapter in [1, 2, 3, 4]:
  g.level = chapter
  g.pieces = g.PIECES.slice(0, chapter)
  g.start_level()
  g.spawn_time = 999.0
  g.elapsed = 24.0 + chapter
  g._process(0.01)
  assert(g.pending_advance and not g.running and not g.unlock)
  assert(g.action.text == labels[chapter - 1], g.action.text)
  if chapter == 2:
   var list = load("res://scripts/visuals/how_to_play.gd").open(g)
   for i in range(8): await process_frame
   var sc := list.get_parent() as ScrollContainer
   var body := list.get_child(7) as Label
   assert(list.get_child(6).text == "STORY")
   var step := body.text.split("\n")[1]
   assert(("LIFT SILVER LANTERN" in step and "HELP THE FIREFLY" in step and "SPEAK KINDLY TO THE TURTLE" in step and "OFFER A MOCHI" in step) == (args[1] == "after"))
   sc.scroll_vertical = maxi(0, int(body.position.y + body.size.y - sc.size.y + 22))
   for i in range(6): await process_frame
   assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
   list.get_parent().get_parent().queue_free()
  g.on_action()
  assert(g.running and g.unlock and not g.pending_advance and g.level == chapter)
 print("VERIFIED all four timed chapter encounter actions begin their crossing")
 quit()
