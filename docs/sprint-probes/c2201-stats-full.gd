extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.options.sound = false
 g.options.motion_system = false
 g.stats["normal"] = {"best": 1240, "distance": 640, "treats": 88, "runs": 14, "seconds": 900, "golds": 3, "gold_fastest": 100, "near_best": 4}
 g.stats["chase"] = {"best": 4200, "distance": 640, "treats": 30, "runs": 9, "seconds": 700, "golds": 1, "gold_fastest": 140, "near_best": 6, "closest": 4.4}
 g.stats["mission"] = {"best": 900, "distance": 640, "treats": 22, "runs": 4, "seconds": 130, "completions": 3, "fastest": 95}
 g.open_stats()
 for i in range(20): await process_frame
 print("BLOCKS:")
 for key in ["normal", "chase", "mission"]:
  print("  ", g.mode_records_text(key, g.stats.get(key, {})).replace("\n", " / "))
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2201-stats-%s.png" % args[0]) == OK)
 quit()
