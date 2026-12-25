extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(6): await process_frame
 root.size = Vector2i(844,390)
 for i in range(4): await process_frame
 g.set_process(false)
 root.size = Vector2i(844,390)
 for i in range(4): await process_frame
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
 var tag := OS.get_cmdline_user_args()[0]
 var sc: ScrollContainer = g.summary_scroll
 print("Actions ", InputMap.action_get_events("ui_up"), " ", InputMap.action_get_events("ui_accept"))
 var initial: Control = root.gui_get_focus_owner()
 print("Initial=", initial.text)
 var first_confirm := true
 for button in [JOY_BUTTON_DPAD_UP, JOY_BUTTON_A, JOY_BUTTON_DPAD_DOWN, JOY_BUTTON_A]:
  for state in [true,false]:
   var event := InputEventJoypadButton.new()
   event.button_index = button
   event.pressed = state
   event.pressure = 1.0 if state else 0.0
   Input.parse_input_event(event)
   Input.flush_buffered_events()
   await process_frame
  var owner: Control = root.gui_get_focus_owner()
  print("button=",button," focus=",owner.text if owner is BaseButton else owner," scroll=",sc.scroll_vertical," running=",g.running)
  if button == JOY_BUTTON_A and first_confirm:
   first_confirm = false
   root.get_texture().get_image().save_png("/downloads/c1979-confirm-%s.png" % tag)
   assert(sc.scroll_vertical > 0 if tag == "after" else sc.scroll_vertical == 0)
 if tag == "after": assert(g.running)
 else: assert(not g.running)
 quit()
