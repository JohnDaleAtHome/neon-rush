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
 g.options.light = true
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
 assert(g.summary_scrolls() and g.summary_scroll.visible)
 g.summary_scroll.scroll_vertical = 100000
 await process_frame
 var previous_offset: int = g.summary_scroll.scroll_vertical
 assert(previous_offset > 0)
 g.action.grab_focus()
 for pressed in [true, false]:
  var event := InputEventJoypadButton.new()
  event.button_index = JOY_BUTTON_A
  event.pressed = pressed
  event.pressure = 1.0 if pressed else 0.0
  Input.parse_input_event(event)
  Input.flush_buffered_events()
  await process_frame
 g.update_hud()
 await process_frame
 await RenderingServer.frame_post_draw
 assert(g.running)
 print("Previous scroll=",previous_offset," retry still scrolls=",g.summary_scrolls()," scroll is visible=",g.summary_scroll.visible," message top=",g.message.global_position.y," banner=",g.message.text)
 root.get_texture().get_image().save_png("/downloads/c1981-retry-%s.png" % tag)
 assert(g.summary_scroll.visible == (tag == "before"))
 assert(g.summary_scrolls() == (tag == "before"))
 quit()
