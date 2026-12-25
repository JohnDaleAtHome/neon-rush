extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(6): await process_frame
 g.set_process(false)
 root.size = Vector2i(844,390)
 for i in range(4): await process_frame
 print("EMULATE=", Input.emulate_mouse_from_touch)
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
 sc.gui_input.connect(func(e): print("gui=", e.as_text()))
 var c: Vector2 = root.get_final_transform() * sc.get_global_rect().get_center()
 print("ROOT=",root.size," FINAL=",root.get_final_transform()," RECT=",sc.get_global_rect()," PRESS=",c)
 print("DEADZONE=", sc.scroll_deadzone if "scroll_deadzone" in sc else "n/a", " FOCUS=", sc.focus_mode)
 var press := InputEventScreenTouch.new()
 press.index = 0; press.pressed = true; press.position = c
 Input.parse_input_event(press)
 Input.flush_buffered_events()
 await process_frame
 for step in range(4):
  var drag := InputEventScreenDrag.new()
  drag.index = 0; drag.position = c + Vector2(0, -20 * (step + 1)); drag.relative = Vector2(0, -20); drag.screen_relative = Vector2(0, -20)
  Input.parse_input_event(drag)
  Input.flush_buffered_events()
  await process_frame
 var release := InputEventScreenTouch.new()
 release.index = 0; release.pressed = false; release.position = c + Vector2(0, -80)
 Input.parse_input_event(release)
 Input.flush_buffered_events()
 await process_frame
 print("AFTER_TOUCH=", sc.scroll_vertical)
 g.get_viewport().get_texture().get_image().save_png("/downloads/c1977-touch-" + OS.get_cmdline_user_args()[0] + ".png")
 # Keyboard with focus on the scroll container.
 sc.grab_focus()
 await process_frame
 print("FOCUSED=", root.gui_get_focus_owner() == sc)
 var key := InputEventKey.new(); key.keycode = KEY_DOWN; key.physical_keycode = KEY_DOWN; key.pressed = true
 Input.parse_input_event(key)
 Input.flush_buffered_events()
 await process_frame
 print("AFTER_KEY=", sc.scroll_vertical)
 # Controller: ui_down action.
 var ev := InputEventAction.new(); ev.action = "ui_down"; ev.pressed = true
 Input.parse_input_event(ev)
 Input.flush_buffered_events()
 await process_frame
 print("AFTER_PAD=", sc.scroll_vertical)
 quit()
