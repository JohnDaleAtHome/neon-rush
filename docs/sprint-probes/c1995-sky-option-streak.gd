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
 g.apply_options()
 g.shoot_star_next = 5.0
 for i in range(326): g._process(1.0 / 60.0)
 assert(is_instance_valid(g.shoot_star), "full motion with sky on shows the ambient streak")
 var star := g.shoot_star as ColorRect
 print("Streak before turning sky off: ",star.position," alpha ",star.modulate.a)
 g.options.stars = false
 g.apply_options()
 await process_frame
 var tag := OS.get_cmdline_user_args()[0]
 var visible: bool = is_instance_valid(g.shoot_star) and g.shoot_star.is_visible_in_tree()
 print("Streak visible after turning sky off: ",visible)
 assert(not g.sky_stars.visible and visible == (tag == "before"))
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c1995-sky-option-streak-%s.png" % tag) == OK)
 if tag == "after":
  for i in range(1100): g._process(1.0 / 60.0)
  assert(g.shoot_star == null, "sky off stays streak-free through another normal interval")
 quit()
