extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(4): await process_frame
 g.options.sound=false; g.options.motion=false; g.options.light=false
 root.size = Vector2i(844,390)
 for i in range(6): await process_frame
 g.mode = "easy"; g.start_level()
 for i in range(20): await process_frame
 g.score = 1450; g.distance = 312.0; g.collected = 9; g.finish_run("crash")
 for i in range(24): await process_frame
 var vp = g.get_viewport().get_visible_rect().size
 print("vp=", vp, " panel=", g.panel.get_global_rect(), " panel_min=", g.panel.get_combined_minimum_size())
 for b in g.panel.find_children("*", "Button", true, false):
  if not b.is_visible_in_tree(): continue
  var r: Rect2 = b.get_global_rect()
  print("  BTN [", b.text, "] y=", snappedf(r.position.y,0.1), " h=", snappedf(r.size.y,0.1), " bottom=", snappedf(r.end.y,0.1), " offscreen=", r.end.y > vp.y + 0.5)
 print("msg=", g.message.get_global_rect(), " scrolls=", g.summary_scrolls())
 quit()
