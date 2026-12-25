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
 for i in range(320): g._process(1.0 / 60.0)
 var streak := g.shoot_star as ColorRect
 assert(is_instance_valid(streak) and streak.visible)
 var tag := OS.get_cmdline_user_args()[0]
 print("Streak geometry: ",streak.position," alpha ",streak.modulate.a," angle ",streak.rotation_degrees)
 assert((streak.material is ShaderMaterial) == (tag == "after"))
 await RenderingServer.frame_post_draw
 var img := root.get_texture().get_image()
 assert(img.save_png("/downloads/c2000-streak-tail-%s.png" % tag) == OK)
 var y: float = streak.position.y
 var x: float = streak.position.x
 var crop := img.get_region(Rect2i(int(x)-5, int(y)-18, 56, 26))
 crop.resize(336,156,Image.INTERPOLATE_NEAREST)
 assert(crop.save_png("/downloads/c2000-streak-tail-crop-%s.png" % tag) == OK)
 quit()
