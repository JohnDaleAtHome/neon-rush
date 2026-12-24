extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.reduced_motion = true
 g.mode = "story"
 g.level = 0
 g.start_level()
 g.spawn_time = 999.0
 g.dew = 3
 g.update_hud()
 print("ROW3=", g.hud.text.split("\n")[2])
 print("HAS_TARGET=", g.hud.text.contains("Dew 3 / 6"))
 g.level = 1
 g.start_level()
 g.spawn_time = 999.0
 g.score = 250
 g.update_hud()
 print("LEVEL2_ROW3=", g.hud.text.split("\n")[2])
 var args = OS.get_cmdline_user_args()
 if args.size() > 0:
  g.level = 0
  g.start_level()
  g.spawn_time = 999.0
  g.dew = 3
  g.update_hud()
  g.set_process(true)
  for i in range(3): await process_frame
  assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 quit()
