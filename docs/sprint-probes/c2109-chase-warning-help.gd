extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var help := preload("res://scripts/visuals/how_to_play.gd")
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = true
 g.mode = "chase"
 g.start_level()
 g.spawn_time = 999.0
 g.shadow_gap = 7.7
 g.toggle_pause()
 assert("TOO CLOSE in 1.5s" in g.message.text)
 g._process(0.2)
 assert(is_equal_approx(g.shadow_gap, 7.7))
 g.toggle_pause()
 var warning := -1.0
 for frame in range(1, 401):
  g._process(0.016)
  if warning < 0 and g.shadow_gap < 6.0:
   warning = frame * 0.016
   assert(g.running and g.hearts == 3)
   g.toggle_pause()
   assert("1 more treat to clear TOO CLOSE." in g.message.text and "TOO CLOSE in" not in g.message.text)
   g.toggle_pause()
  if not g.running:
   var catch_time := frame * 0.016
   assert(absf(warning - 1.55) < 0.03 and absf(catch_time - 4.73) < 0.03)
   assert(g.shadow_gap <= 2.5 and "Shadow caught you at full health." in g.message.text)
   print("CHASE: warning at ", warning, "s, catch at ", catch_time, "s")
   break
 assert(not g.running)
 var list: VBoxContainer = help.open(g)
 for i in range(4): await process_frame
 var body: Label
 for child in list.get_children():
  if child is Label and "CHASE: the Shadow number" in child.text:
   body = child
   break
 assert(is_instance_valid(body))
 assert(("how long until it catches you" in body.text) == (args[0] == "before"))
 if args[0] == "after": assert("time until the warning, not the catch" in body.text and "At 2.5m" in body.text)
 var prefix := body.text.split("\nCHASE:", false, 1)[0]
 var measure: Label = body.duplicate()
 measure.position = Vector2(10000, 0)
 measure.text = prefix
 root.add_child(measure)
 await process_frame
 measure.size.x = body.size.x
 var before_chase: int = measure.get_line_count()
 var pitch: int = body.get_line_height() + body.get_theme_constant("line_spacing")
 var scroll := list.get_parent() as ScrollContainer
 scroll.scroll_vertical = int(body.position.y) + (before_chase - 1) * pitch
 print("CHASE: entered Help at scroll ", scroll.scroll_vertical, "; row ", before_chase, " pitch ", pitch)
 measure.queue_free()
 for i in range(4): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2109-chase-help-%s-%s.png" % [args[0], args[1]]) == OK)
 quit()
