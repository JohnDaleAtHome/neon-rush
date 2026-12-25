extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 seed(8128)
 g.rng.seed = 104729
 g.mode = "normal"
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = false
 g.options.light = false
 g.options.stars = false
 g.start_level()
 g.spawn_time = 9999.0
 for i in range(30): g._process(1.0 / 60.0)
 g.run_best_at_start = 100
 g.score = 168
 g.distance = 125
 g.collected = 4
 g.elapsed = 13
 g.hit_stop_active = true # Make the rendered frame independent of wall-clock hit stop.
 g.last_hit_kind = "tall"
 g.hurt(-1.0)
 g._process(0.05)
 assert(not g.running and g.action.text == "RETRY CLASSIC")
 assert(g.gold_flash.visible and g.hurt_flash.visible and g.hurt_edge.visible)
 g.on_action()
 var max_camera_offset: float = g.camera.position.distance_to(g.FEEL_CAMERA_BASE)
 for i in range(6):
  g._process(1.0 / 60.0)
  max_camera_offset = maxf(max_camera_offset, g.camera.position.distance_to(g.FEEL_CAMERA_BASE))
 var tag := OS.get_cmdline_user_args()[0]
 assert(g.running and g.run_fade.visible and is_equal_approx(g.run_fade.modulate.a, 5.0 / 7.0))
 print("Previous-hit camera motion after Retry, first 100ms max offset: ",max_camera_offset,"; current shake ",g.shake)
 assert(max_camera_offset > 0.02 if tag == "before" else is_zero_approx(max_camera_offset))
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2009-retry-steady-camera-%s.png" % tag) == OK)
 quit()
