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
 var old_hit: Node3D = g.feel_bursts.back().node
 g._process(0.05)
 assert(not g.running and g.action.text == "RETRY CLASSIC")
 assert(g.gold_flash.visible and g.hurt_flash.visible and g.hurt_edge.visible)
 g.on_action()
 for i in range(11): g._process(1.0 / 60.0)
 var tag := OS.get_cmdline_user_args()[0]
 assert(g.running and g.run_fade.visible and is_equal_approx(g.run_fade.modulate.a, 10.0 / 21.0))
 var old_visible := is_instance_valid(old_hit) and old_hit.visible
 print("Old red hit burst visible during Retry: ", old_visible, "; tracked bursts (old + fresh): ",g.feel_bursts.size())
 assert(old_visible == (tag == "before"))
 assert(g.feel_bursts.size() == (2 if tag == "before" else 1))
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2008-retry-clears-old-particles-%s.png" % tag) == OK)
 quit()
