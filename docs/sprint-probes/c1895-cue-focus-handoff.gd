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
 for i in range(8): await process_frame
 var cue = g.summary_cue
 cue.grab_focus()
 for i in range(2): await process_frame
 print("FOCUS_CUE=", root.gui_get_focus_owner() == cue, " visible=", cue.visible)
 # Press the cue (keyboard Enter) until it hides.
 for i in range(6):
  if not cue.visible: break
  var e := InputEventKey.new(); e.keycode = KEY_ENTER; e.physical_keycode = KEY_ENTER; e.pressed = true
  root.push_input(e)
  var r := InputEventKey.new(); r.keycode = KEY_ENTER; r.physical_keycode = KEY_ENTER; r.pressed = false
  root.push_input(r)
  for j in range(4): await process_frame
 print("AFTER cue_visible=", cue.visible, " owner_is_cue=", root.gui_get_focus_owner() == cue, " owner=", root.gui_get_focus_owner())
 var e2 := InputEventKey.new(); e2.keycode = KEY_TAB; e2.physical_keycode = KEY_TAB; e2.pressed = true
 root.push_input(e2)
 for j in range(3): await process_frame
 print("TAB owner=", root.gui_get_focus_owner(), " visible=", (root.gui_get_focus_owner() as Control).visible if root.gui_get_focus_owner() else "none")
 quit()
