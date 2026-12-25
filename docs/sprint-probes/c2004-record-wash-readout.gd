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
 g.run_best_at_start = 100
 g.score = 168
 g.distance = 125
 g.collected = 4
 g.elapsed = 13
 g.update_hud()
 g.finish_run("Probe")
 for i in range(12): g._process(1.0 / 60.0)
 var tag := OS.get_cmdline_user_args()[0]
 var wash := g.gold_flash as ColorRect
 assert(is_instance_valid(wash) and wash.visible and is_equal_approx(wash.color.a, 0.2))
 assert(wash.get_index() > g.dimmer.get_index())
 assert((wash.get_index() < g.panel.get_index()) == (tag == "after"))
 print("Gold opacity ", wash.color.a, "; dimmer ", g.dimmer.get_index(), "; wash ", wash.get_index(), "; card ",g.panel.get_index())
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2004-record-wash-readout-%s.png" % tag) == OK)
 quit()
