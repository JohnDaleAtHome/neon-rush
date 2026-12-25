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
 g.options.stars = true
 g.start_level()
 g.spawn_time = 9999.0
 # Settle the view at the existing Classic speed cap, without a long run.
 g.speed = 32.0
 for i in range(60): g.update_feel(1.0 / 60.0)
 assert(g.camera.fov > g.base_fov + 3.0)
 g.elapsed = 60.0
 g.score = 2000
 g.distance = 1200
 g.hit_stop_active = true
 g.last_hit_kind = "tall"
 g.hurt()
 assert(not g.running and g.action.text == "RETRY CLASSIC")
 g.on_action()
 var tag := OS.get_cmdline_user_args()[0]
 var first_fov: float = g.camera.fov
 assert((first_fov > g.base_fov + 3.0) == (tag == "before"))
 for i in range(9): g._process(1.0 / 60.0)
 print("Default portrait FOV ",g.base_fov,"; Retry frame zero ",first_fov,"; after 150ms ",g.camera.fov)
 assert(g.running and (g.camera.fov > g.base_fov + 2.0) == (tag == "before"))
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2013-retry-starting-fov-%s.png" % tag) == OK)
 quit()
