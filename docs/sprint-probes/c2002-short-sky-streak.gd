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
 var picker := RandomNumberGenerator.new()
 for seed_id in range(100):
  picker.seed = seed_id
  if picker.randf_range(30,170) < 163.0: continue
  g.shoot_star_rng.seed = seed_id
  break
 g.shoot_star_next = 0.01
 g._process(0.02)
 assert(is_instance_valid(g.shoot_star))
 while g.shoot_star_t < 0.65: g._process(1.0 / 60.0)
 var tag := OS.get_cmdline_user_args()[0]
 var size := root.get_visible_rect().size
 var tip: Vector2 = g.shoot_star.position + g.shoot_star.pivot_offset
 print("Logical viewport: ", size, "; leader: ", tip, "; horizon guide: ", g.camera.unproject_position(Vector3(0,0,-250)).y)
 assert(size.x > size.y and size.y < 650)
 assert((tip.y < size.y * 0.32) == (tag == "after"))
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2002-short-sky-streak-%s.png" % tag) == OK)
 quit()
