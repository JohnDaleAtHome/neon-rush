extends SceneTree
func _init(): call_deferred("run")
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
 for i in range(6): await process_frame
 var sc = g.summary_scroll
 var cue = g.summary_cue
 print("CUE=", cue.visible, " rect=", cue.get_global_rect(), " START=", sc.scroll_vertical)
 var press := InputEventMouseButton.new()
 press.button_index = MOUSE_BUTTON_LEFT
 press.pressed = true
 press.position = cue.get_global_rect().get_center()
 root.push_input(press)
 await process_frame
 print("AFTER_TAP=", sc.scroll_vertical)
 var release := InputEventMouseButton.new()
 release.button_index = MOUSE_BUTTON_LEFT
 release.pressed = false
 release.position = press.position
 root.push_input(release)
 for i in range(3): await process_frame
 print("AFTER_RELEASE=", sc.scroll_vertical, " CUE=", cue.visible)
 var args = OS.get_cmdline_user_args()
 if args.size() > 0:
  assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 # Tap again until the end; the cue must clear.
 for i in range(6):
  if not cue.visible: break
  var p2 := InputEventMouseButton.new()
  p2.button_index = MOUSE_BUTTON_LEFT
  p2.pressed = true
  p2.position = cue.get_global_rect().get_center()
  root.push_input(p2)
  var r2 := InputEventMouseButton.new()
  r2.button_index = MOUSE_BUTTON_LEFT
  r2.pressed = false
  r2.position = p2.position
  root.push_input(r2)
  for j in range(3): await process_frame
 print("END=", sc.scroll_vertical, " MAX=", sc.get_v_scroll_bar().max_value - sc.get_v_scroll_bar().page, " CUE=", cue.visible)
 quit()
