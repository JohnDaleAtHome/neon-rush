extends SceneTree
func _init(): call_deferred("run")
func key(k: int) -> void:
 var e := InputEventKey.new(); e.keycode = k; e.physical_keycode = k; e.pressed = true
 root.push_input(e)
 var r := InputEventKey.new(); r.keycode = k; r.physical_keycode = k; r.pressed = false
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
 var btn: Button = null
 for b in g.panel.get_children():
  if b is Button and b.visible:
   btn = b; break
 print("SCROLL_RANGE=0..", sc.get_v_scroll_bar().max_value - sc.get_v_scroll_bar().page, " BUTTON=", btn.text if btn else "none")
 btn.grab_focus()
 for i in range(2): await process_frame
 print("FOCUS_ON_BUTTON=", root.gui_get_focus_owner() == btn)
 for pair in [["PAGEDOWN", KEY_PAGEDOWN], ["END", KEY_END], ["HOME", KEY_HOME], ["PAGEUP", KEY_PAGEUP]]:
  var before = sc.scroll_vertical
  key(pair[1])
  for i in range(3): await process_frame
  print(pair[0], " ", before, " -> ", sc.scroll_vertical, " cue=", g.summary_cue.visible, " focus_on_button=", root.gui_get_focus_owner() == btn)
 quit()
