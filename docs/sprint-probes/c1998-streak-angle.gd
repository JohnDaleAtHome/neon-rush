extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.rng.seed = 104729
 g.mode = "normal"
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = false
 g.options.light = false
 g.options.stars = true
 g.start_level()
 g.spawn_time = 9999.0
 g.shoot_star_next = 5.0
 for i in range(326): g._process(1.0 / 60.0)
 var streak := g.shoot_star as ColorRect
 assert(is_instance_valid(streak))
 var trail := (g.shoot_star_from - g.shoot_star_to) as Vector2
 var error := absf(angle_difference(streak.rotation, trail.angle()))
 var tag := OS.get_cmdline_user_args()[0]
 print("Travel's trailing direction: ",rad_to_deg(trail.angle())," degrees. Streak: ",streak.rotation_degrees," degrees. Error: ",rad_to_deg(error)," degrees.")
 assert(error < 0.01 if tag == "after" else error > deg_to_rad(20))
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c1998-streak-angle-%s.png" % tag) == OK)
 quit()
