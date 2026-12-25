extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 seed(8128)
 g.rng.seed = 104729
 g.mode = "story"
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = false
 g.options.light = false
 g.options.stars = false
 g.start_level()
 g.spawn_time = 9999.0
 for i in range(30): g._process(1.0 / 60.0)
 g.magnet_time = 0.07
 g.shield = true
 g._process(0.05)
 assert(g.shield_bubble.visible and g.magnet_ring.visible)
 g.hit_stop_active = true
 g.last_hit_kind = "low"
 g.hurt()
 g._process(0.05)
 assert(not g.shield and g.magnet_time == 0.0 and g.magnet_fade_t > 0 and g.shield_pop_t > 0)
 g.toggle_pause()
 g.request_discard("restart")
 g.request_discard("restart")
 for i in range(9): g._process(1.0 / 60.0)
 var tag := OS.get_cmdline_user_args()[0]
 assert(g.running and not g.shield and g.magnet_time == 0.0)
 assert(g.magnet_ring.visible == (tag == "before") and g.shield_bubble.visible == (tag == "before"))
 print("Restart timers with both pickups inactive: magnet fade ",g.magnet_fade_t,", shield fade ",g.shield_pop_t)
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2011-restart-no-phantom-powerups-%s.png" % tag) == OK)
 quit()
