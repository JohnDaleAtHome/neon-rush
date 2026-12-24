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
 g.stats["chase"] = {"best": 4200, "distance": 640, "treats": 40, "seconds": 300, "runs": 9, "golds": 1}
 g.mode = "chase"
 g.start_level()
 g.spawn_time = 999.0
 g.score = 3120; g.distance = 512.0; g.collected = 14; g.elapsed = 241.0
 g.shadow_gap = 7.2; g.closest_shadow_gap = 6.1; g.shadow_reliefs = 5
 g.near_miss_total = 12; g.best_near_miss_streak = 4; g.hearts = 2
 g.finish_run("A tall block caught you.", "RUN OVER", "Tall block. Switch lanes.")
 for i in range(4): await process_frame
 var sc = g.summary_scroll
 print("SCROLL_EXISTS=", sc != null, " VISIBLE=", sc.visible if sc != null else false)
 print("SCROLL_RECT=", sc.get_global_rect() if sc != null else Rect2())
 print("V_MAX=", sc.get_v_scroll_bar().max_value if sc != null else 0, " PAGE=", sc.get_v_scroll_bar().page if sc != null else 0)
 print("BEFORE=", sc.scroll_vertical if sc != null else -1)
 # Mouse wheel over the summary window.
 var wheel := InputEventMouseButton.new()
 wheel.button_index = MOUSE_BUTTON_WHEEL_DOWN
 wheel.pressed = true
 wheel.position = sc.get_global_rect().get_center() if sc != null else Vector2.ZERO
 wheel.factor = 1.0
 root.push_input(wheel)
 await process_frame
 print("AFTER_WHEEL=", sc.scroll_vertical)
 # Keyboard: focus the scroll container and press down.
 sc.grab_focus()
 var key := InputEventKey.new()
 key.keycode = KEY_DOWN
 key.physical_keycode = KEY_DOWN
 key.pressed = true
 root.push_input(key)
 await process_frame
 print("AFTER_KEY=", sc.scroll_vertical)
 # Touch drag inside the window.
 var drag := InputEventScreenDrag.new()
 drag.position = sc.get_global_rect().get_center()
 drag.relative = Vector2(0, -40)
 drag.screen_relative = Vector2(0, -40)
 root.push_input(drag)
 await process_frame
 print("AFTER_DRAG=", sc.scroll_vertical)
 print("FOCUSED=", root.gui_get_focus_owner() == sc if root.has_method("gui_get_focus_owner") else "n/a")
 var args = OS.get_cmdline_user_args()
 if args.size() > 0:
  sc.scroll_vertical = 0
  for i in range(4): await process_frame
  assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
  sc.scroll_vertical = 9999
  for i in range(4): await process_frame
  assert(root.get_viewport().get_texture().get_image().save_png(args[1]) == OK)
 quit()
