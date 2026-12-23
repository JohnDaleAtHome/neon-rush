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
 for chapter in [0, 1, 2, 4]:
  g.level = chapter
  g.pieces = g.PIECES.slice(0, chapter)
  g.save_checkpoint()
  var saved := FileAccess.get_file_as_string("user://journey.json")
  g.start_level()
  g.begin_unlock()
  g.update_hud()
  assert(g.progress_label.text.begins_with("AUTO · ") and not g.playable_sea_exit())
  if chapter == 2:
   var list = load("res://scripts/visuals/how_to_play.gd").open(g)
   for i in range(8): await process_frame
   var sc := list.get_parent() as ScrollContainer
   var body := list.get_child(7) as Label
   assert(list.get_child(6).text == "STORY")
   var step := body.text.split("\n")[1]
   assert(("Crossings marked AUTO need no input." in step) == (args[1] == "after"))
   sc.scroll_vertical = maxi(0, int(body.position.y + body.size.y - sc.size.y + 22))
   for i in range(6): await process_frame
   assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
   list.get_parent().get_parent().queue_free()
  for tick in range(290): g._process(1.0 / 60.0)
  assert(g.level == chapter and FileAccess.get_file_as_string("user://journey.json") == saved)
  for tick in range(30):
   if not g.unlock: break
   g._process(1.0 / 60.0)
  assert(g.level == chapter + 1 and g.pieces == g.PIECES.slice(0, chapter + 1))
  assert(FileAccess.get_file_as_string("user://journey.json") != saved)
  print("VERIFIED automatic crossing saves without input in chapter ", chapter + 1)
 g.level = 3
 g.pieces = g.PIECES.slice(0, 3)
 g.start_level()
 g.begin_unlock()
 g.update_hud()
 assert(g.playable_sea_exit() and not g.progress_label.text.begins_with("AUTO · "))
 quit()
