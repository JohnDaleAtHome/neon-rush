extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var story := args.size() > 1 and args[1] == "story"
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 seed(8128)
 g.rng.seed = 104729
 g.mode = "story" if story else "normal"
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = false
 g.options.light = false
 g.options.stars = false
 g.start_level()
 g.spawn_time = 9999.0
 for i in range(30): g._process(1.0 / 60.0)
 if story:
  g.dew = 1
  g._process(0.05)
  assert(g.progress_label.scale.x > 1.1)
  g.toggle_pause()
  g.request_discard("restart")
  g.request_discard("restart")
 else:
  g.run_best_at_start = 100
  g.score = 168
  g.distance = 125
  g.collected = 4
  g.elapsed = 13
  g.hit_stop_active = true
  g.last_hit_kind = "tall"
  g.hurt(-1.0)
  g._process(0.05)
  assert(not g.running and g.action.text == "RETRY CLASSIC")
  g.on_action()
 for i in range(6): g._process(1.0 / 60.0)
 var tag := args[0]
 assert(g.running and g.run_fade.visible and is_equal_approx(g.run_fade.modulate.a, 5.0 / 7.0))
 var label := (g.progress_label if story else g.hud) as Label
 print("Label scale after 100ms: ",label.scale.x,"; tint: ",label.self_modulate)
 assert(label.scale.x > 1.02 if tag == "before" else label.scale == Vector2.ONE)
 await RenderingServer.frame_post_draw
 var name := tag + "-story" if story else tag
 assert(root.get_texture().get_image().save_png("/downloads/c2010-retry-clears-hud-pulse-%s.png" % name) == OK)
 quit()
