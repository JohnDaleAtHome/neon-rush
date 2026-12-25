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
 assert(g.summary_scrolls() and g.summary_cue.visible)
 g.summary_cue.grab_focus()
 assert(g.summary_cue.has_focus())
 root.size = Vector2i(390,844)
 for i in range(5): await process_frame
 assert(not g.summary_scrolls() and not g.summary_cue.visible)
 print("Focus after resize: ", g.action.text if g.action.has_focus() else root.gui_get_focus_owner())
 assert(root.gui_get_focus_owner() == (g.action if tag == "after" else null))
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c1989-card-rotate-%s.png" % tag) == OK)
 for pressed in [true, false]:
  var e := InputEventKey.new()
  e.keycode = KEY_ENTER
  e.pressed = pressed
  Input.parse_input_event(e)
  Input.flush_buffered_events()
  await process_frame
 print("Enter started Retry: ",g.running)
 assert(g.running == (tag == "after"))
 quit()
