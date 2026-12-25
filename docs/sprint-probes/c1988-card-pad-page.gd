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
 var scroll: ScrollContainer = g.summary_scroll
 var active := root.gui_get_focus_owner() as Button
 assert(scroll.scroll_vertical == 0 and active.text == "RETRY CHASE")
 await pad(JOY_BUTTON_RIGHT_SHOULDER)
 var tag := OS.get_cmdline_user_args()[0]
 var down := scroll.scroll_vertical
 print("Right shoulder 0 -> ",down," focus stayed ",active == root.gui_get_focus_owner())
 assert(down == (88 if tag == "after" else 0))
 assert(not g.running)
 await RenderingServer.frame_post_draw
 root.get_texture().get_image().save_png("/downloads/c1988-card-pad-%s.png" % tag)
 await pad(JOY_BUTTON_LEFT_SHOULDER)
 assert(scroll.scroll_vertical == 0 and active == root.gui_get_focus_owner() and not g.running)
 print("Left shoulder ",down," -> 0")
 quit()
func pad(button: JoyButton) -> void:
 for pressed in [true,false]:
  var e := InputEventJoypadButton.new()
  e.button_index = button
  e.pressed = pressed
  e.pressure = 1.0 if pressed else 0.0
  Input.parse_input_event(e)
  Input.flush_buffered_events()
  await process_frame
