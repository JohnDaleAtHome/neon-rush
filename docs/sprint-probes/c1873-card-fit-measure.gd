extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(6): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion = true
 g.options.light = false
 var screen: Vector2 = root.get_visible_rect().size
 print("SCREEN=", screen)
 # Longest results card: chase with every history line.
 g.stats["chase"] = {"best": 4200, "distance": 640, "treats": 40, "seconds": 300, "runs": 9, "golds": 1}
 g.mode = "chase"
 g.start_level()
 g.spawn_time = 999.0
 g.score = 3120; g.distance = 512.0; g.collected = 14; g.elapsed = 241.0
 g.shadow_gap = 7.2; g.closest_shadow_gap = 6.1; g.shadow_reliefs = 5
 g.near_miss_total = 12; g.best_near_miss_streak = 4; g.hearts = 2
 g.finish_run("A tall block caught you.", "RUN OVER", "Tall block. Switch lanes.")
 for i in range(4): await process_frame
 print("-- RESULTS CARD")
 print("MSG=", g.message.get_global_rect(), " LINES=", g.message.get_line_count())
 print("PANEL=", g.panel.get_global_rect())
 for b in g.panel.get_children():
  if b is Control and b.visible: print("BTN ", String(b.name), " ", b.get_global_rect(), " inside=", b.get_global_rect().end.y <= screen.y)
 # Longest pause card: chase mid-run with every line.
 g.stats["chase"] = {"best": 4200, "distance": 640, "treats": 40, "seconds": 300, "runs": 9, "golds": 1}
 g.mode = "chase"
 g.start_level()
 g.spawn_time = 999.0
 g.score = 3120; g.distance = 512.0; g.collected = 14; g.elapsed = 241.0
 g.shadow_gap = 5.2; g.closest_shadow_gap = 4.1; g.shadow_reliefs = 5
 g.near_miss_total = 12; g.best_near_miss_streak = 4; g.hearts = 1
 g.near_miss_streak = 3; g.near_miss_last = 240.0
 g.magnet_time = 0.0; g.chain = 2; g.chain_time = 2.5
 g.toggle_pause()
 for i in range(4): await process_frame
 print("-- PAUSE CARD")
 print("MSG=", g.message.get_global_rect(), " LINES=", g.message.get_line_count())
 print("PANEL=", g.panel.get_global_rect())
 for b in g.panel.get_children():
  if b is Control and b.visible: print("BTN ", String(b.name), " ", b.get_global_rect(), " inside=", b.get_global_rect().end.y <= screen.y)
 var args = OS.get_cmdline_user_args()
 if args.size() > 0:
  for i in range(4): await process_frame
  assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 quit()
