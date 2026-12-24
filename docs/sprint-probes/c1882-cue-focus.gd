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
 print("CUE type=", cue.get_class(), " focusable=", cue.focus_mode, " visible=", cue.visible, " rect=", cue.get_global_rect(), " start=", sc.scroll_vertical)
 # Tab until the cue has focus.
 var i := 0
 for k in range(10):
  i = k
  if root.gui_get_focus_owner() == cue: break
  var t := InputEventKey.new(); t.keycode = KEY_TAB; t.physical_keycode = KEY_TAB; t.pressed = true
  root.push_input(t)
  for j in range(2): await process_frame
 print("TABS_TO_CUE=", i, " focused=", root.gui_get_focus_owner() == cue)
 cue.pressed.emit()
 for j in range(3): await process_frame
 print("AFTER_ACTIVATE scroll=", sc.scroll_vertical, " cue_visible=", cue.visible)
 # wheel over the cue still reaches the summary
 var wheel := InputEventMouseButton.new(); wheel.button_index = MOUSE_BUTTON_WHEEL_DOWN; wheel.pressed = true
 wheel.position = cue.get_global_rect().get_center(); wheel.factor = 1.0
 root.push_input(wheel)
 for j in range(3): await process_frame
 print("AFTER_WHEEL scroll=", sc.scroll_vertical)
 quit()
