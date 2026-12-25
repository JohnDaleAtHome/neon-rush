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
 g.options.buttons = true
 g.start_level()
 g.spawn_time = 9999.0
 for i in range(3): g._process(1.0 / 60.0)
 var tag := OS.get_cmdline_user_args()[0]
 var fade := g.run_fade as ColorRect
 assert(g.running and g.pause_button.visible and g.controls.visible)
 assert(fade.visible and is_equal_approx(fade.modulate.a, 6.0 / 7.0))
 assert((fade.get_index() < g.hud.get_index()) == (tag == "after"))
 print("Run-start fade alpha ",fade.modulate.a,"; fade index ",fade.get_index(),"; HUD index ",g.hud.get_index())
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2006-run-fade-controls-%s.png" % tag) == OK)
 quit()
