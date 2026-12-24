extends SceneTree
func _init(): call_deferred("run")
func shot(name: String) -> void:
 assert(root.get_viewport().get_texture().get_image().save_png(name) == OK)
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(6): await process_frame
 g.set_process(false)
 g.options.sound = false; g.options.motion = true; g.options.light = false
 root.size = Vector2i(1082, 500)
 for i in range(2): await process_frame
 g.stats["chase"] = {"best": 4200, "distance": 640, "treats": 40, "seconds": 300, "runs": 9, "golds": 1}
 g.mode = "chase"; g.start_level(); g.spawn_time = 999.0
 g.score = 3120; g.distance = 512.0; g.collected = 14; g.elapsed = 241.0
 g.shadow_gap = 7.2; g.closest_shadow_gap = 6.1; g.shadow_reliefs = 5
 g.near_miss_total = 12; g.best_near_miss_streak = 4; g.hearts = 2
 g.finish_run("A tall block caught you.", "RUN OVER", "Tall block. Switch lanes.")
 for i in range(10): await process_frame
 var sc = g.summary_scroll
 var args = OS.get_cmdline_user_args()
 sc.scroll_vertical = 33
 for i in range(8): await process_frame
 print("OLD scroll=", sc.scroll_vertical, " msg_y=", g.message.position.y)
 shot(args[0])
 sc.scroll_vertical = 44
 for i in range(8): await process_frame
 print("NEW scroll=", sc.scroll_vertical, " msg_y=", g.message.position.y)
 shot(args[1])
 quit()
