extends SceneTree
func _init(): call_deferred("run")
func key(k: int) -> void:
 var e := InputEventKey.new()
 e.keycode = k
 e.physical_keycode = k
 e.pressed = true
 root.push_input(e)
 var r := InputEventKey.new()
 r.keycode = k
 r.physical_keycode = k
 r.pressed = false
 root.push_input(r)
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
 var bar = sc.get_v_scroll_bar()
 print("WINDOW h=", sc.size.y, " PAGE=", bar.page, " MAX=", bar.max_value, " START=", sc.scroll_vertical)
 sc.grab_focus()
 for i in range(2): await process_frame
 print("FOCUS=", root.gui_get_focus_owner() == sc)
 for pair in [["PAGEDOWN", KEY_PAGEDOWN], ["PAGEDOWN2", KEY_PAGEDOWN], ["HOME", KEY_HOME], ["END", KEY_END], ["DOWN", KEY_DOWN], ["DOWN2", KEY_DOWN]]:
  var before = sc.scroll_vertical
  key(pair[1])
  for i in range(3): await process_frame
  print(pair[0], " ", before, " -> ", sc.scroll_vertical, " focus_still=", root.gui_get_focus_owner() == sc, " cue=", g.summary_cue.visible)
 var args = OS.get_cmdline_user_args()
 if args.size() > 0:
  assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 quit()
