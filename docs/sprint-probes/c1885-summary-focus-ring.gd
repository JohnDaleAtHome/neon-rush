extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(6): await process_frame
 g.set_process(false)
 g.options.sound = false; g.options.motion = true; g.options.light = false
 root.size = Vector2i(1082, 500)
 for i in range(3): await process_frame
 g.stats["chase"] = {"best": 4200, "distance": 640, "treats": 40, "seconds": 300, "runs": 9, "golds": 1}
 g.mode = "chase"; g.start_level(); g.spawn_time = 999.0
 g.score = 3120; g.distance = 512.0; g.collected = 14; g.elapsed = 241.0
 g.shadow_gap = 7.2; g.closest_shadow_gap = 6.1; g.shadow_reliefs = 5
 g.near_miss_total = 12; g.best_near_miss_streak = 4; g.hearts = 2
 g.finish_run("A tall block caught you.", "RUN OVER", "Tall block. Switch lanes.")
 for i in range(6): await process_frame
 var sc = g.summary_scroll
 sc.grab_focus()
 for i in range(4): await process_frame
 var sb = sc.get_theme_stylebox("panel")
 print("FOCUSED=", sc.has_focus(), " panel_sb=", sb.get_class() if sb != null else "null", " border=", (sb.border_width_left if sb is StyleBoxFlat else -1))
 var args = OS.get_cmdline_user_args()
 if args.size() > 0: assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 quit()
