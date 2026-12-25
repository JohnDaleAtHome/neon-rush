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
 for i in range(310): g._process(1.0 / 60.0)
 if not is_instance_valid(g.shoot_star):
  g.shoot_star_next = 0.01
  g._process(1.0 / 60.0)
 var tag := OS.get_cmdline_user_args()[0]
 var width: float = root.get_visible_rect().size.x
 assert(width > 844.0 and is_instance_valid(g.shoot_star))
 var entry: float = g.shoot_star_from.x
 print("Logical view width ",width,". Streak enters at x ",entry)
 assert(entry > width if tag == "after" else entry < width * 0.5)
 while g.shoot_star_t < 0.37: g._process(1.0 / 60.0)
 var x: float = g.shoot_star.position.x
 print("At 37% of path: x ",x," of ",width)
 assert(x > width * 0.5 if tag == "after" else x < width * 0.5)
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c1997-landscape-streak-%s.png" % tag) == OK)
 quit()
