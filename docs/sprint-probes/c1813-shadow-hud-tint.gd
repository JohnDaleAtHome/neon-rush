extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.reduced_motion = true
 g.options.light = false
 g.mode = "chase"
 g.start_level()
 g.spawn_time = 999.0
 g.shadow_gap = 9.0
 g.update_hud()
 print("SAFE modulate=", g.hud.modulate)
 g.shadow_gap = 5.4
 g.update_hud()
 print("CLOSE modulate=", g.hud.modulate)
 g.hearts = 1
 g.update_hud()
 print("CLOSE_LAST_HEART modulate=", g.hud.modulate)
 g.hearts = 3
 g.mode = "normal"
 g.start_level()
 g.update_hud()
 print("CLASSIC modulate=", g.hud.modulate)
 g.mode = "story"; g.level = 4
 g.start_level()
 g.shadow_gap = 5.4
 g.update_hud()
 print("STORY_L4_CLOSE modulate=", g.hud.modulate)
 g.options.reduced_motion = false
 g.elapsed = 0.3
 g.mode = "chase"
 g.start_level()
 g.spawn_time = 999.0
 g.shadow_gap = 5.4
 g.update_hud()
 print("FEEL_PULSE modulate=", g.hud.modulate)
 var args := OS.get_cmdline_user_args()
 if args.size() > 0:
  g.options.reduced_motion = true
  g.banner_time = 0.0
  g.message.text = ""
  g.shadow_gap = 5.4
  g.update_hud()
  g.set_process(true)
  for i in range(5): await process_frame
  assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 quit()
