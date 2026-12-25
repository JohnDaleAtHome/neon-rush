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
 g.options.stars = false
 g.start_level()
 g.spawn_time = 9999.0
 for i in range(60): g._process(1.0 / 60.0)
 var tag := OS.get_cmdline_user_args()[0]
 g.flash_phase(Color(1.0, 0.65, 0.35))
 g.update_feel(1.0 / 60.0)
 var phase := g.phase_flash as ColorRect
 assert(phase.visible and is_equal_approx(phase.color.a, 0.34 * 29.0 / 30.0))
 print("World wash opacity ", phase.color.a,"; overlay indices: wash ",phase.get_index(),", HUD ",g.hud.get_index())
 assert((phase.get_index() < g.hud.get_index()) == (tag == "after"))
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2003-phase-hud-contrast-%s.png" % tag) == OK)
 quit()
