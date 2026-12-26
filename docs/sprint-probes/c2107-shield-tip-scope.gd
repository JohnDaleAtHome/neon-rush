extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = true
 var variant := OS.get_cmdline_user_args()[0]
 for mode in ["easy", "normal", "hard", "daily", "story", "mission", "chase"]:
  g.mode = mode
  g.level = 0
  g.pieces = []
  g.options.buttons = mode != "mission"
  if mode == "chase":
   g.mode_select.select(g.mode_names.find("chase"))
   g.return_menu()
   if variant == "after": assert("A catch ends the run." in g.message.text and "shield" not in g.message.text.to_lower())
   await capture(variant + "-chase-menu")
  g.start_level()
  g.spawn_time = 999.0
  g.shield_time = 0.001
  for n in range(20): g._process(0.016)
  var spawned: bool = g.entities.any(func(item): return item.get_meta("kind", "") == "shield")
  assert(spawned == (mode in ["easy", "normal", "hard"]))
  print(mode, ": shield spawn ", spawned, " | ", g.message.text.replace("\n", " | "))
  if mode in ["mission", "story"]:
   if variant == "after": assert("Hits cost hearts." in g.message.text and "shield" not in g.message.text.to_lower())
   await capture(variant + "-" + mode)
 quit()
func capture(suffix: String):
 for n in range(6): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2107-shield-%s.png" % suffix) == OK)
