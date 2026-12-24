extends SceneTree
func _init(): call_deferred("run")
func cue_state(g) -> String:
 if g.summary_cue == null or not is_instance_valid(g.summary_cue): return "none"
 return "visible=%s rect=%s text=%s" % [g.summary_cue.visible, g.summary_cue.get_global_rect(), g.summary_cue.text]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(6): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion = true
 g.options.light = false
 g.stats["chase"] = {"best": 4200, "distance": 640, "treats": 40, "seconds": 300, "runs": 9, "golds": 1}
 g.mode = "chase"
 g.start_level()
 g.spawn_time = 999.0
 g.score = 3120; g.distance = 512.0; g.collected = 14; g.elapsed = 241.0
 g.shadow_gap = 7.2; g.closest_shadow_gap = 6.1; g.shadow_reliefs = 5
 g.near_miss_total = 12; g.best_near_miss_streak = 4; g.hearts = 2
 g.finish_run("A tall block caught you.", "RUN OVER", "Tall block. Switch lanes.")
 for i in range(6): await process_frame
 var sc = g.summary_scroll
 print("SCROLL=", sc != null and sc.visible, " CUE_TOP=", cue_state(g))
 var args = OS.get_cmdline_user_args()
 if args.size() > 0:
  assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 if sc != null:
  sc.scroll_vertical = 9999
  for i in range(6): await process_frame
  print("CUE_BOTTOM=", cue_state(g))
  if args.size() > 1:
   assert(root.get_viewport().get_texture().get_image().save_png(args[1]) == OK)
  sc.scroll_vertical = 0
  for i in range(4): await process_frame
  print("CUE_BACK_TOP=", cue_state(g))
 # A portrait card that does not scroll should show no cue.
 g.finish_run("A tall block caught you.", "RUN OVER", "Tall block. Switch lanes.")
 for i in range(4): await process_frame
 print("CUE_AFTER_RESHOW=", cue_state(g))
 quit()
