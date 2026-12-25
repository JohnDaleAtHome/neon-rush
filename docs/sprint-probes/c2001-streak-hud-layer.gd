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
 for i in range(314): g._process(1.0 / 60.0)
 var streak := g.shoot_star as ColorRect
 assert(is_instance_valid(streak) and streak.visible)
 var control := g.pause_button as Button
 var overlap := control.get_global_rect().has_point(streak.position + streak.pivot_offset)
 var tag := OS.get_cmdline_user_args()[0]
 print("Tip at ",streak.position + streak.pivot_offset," intersects Pause ",overlap)
 print("Overlay children: streak ",streak.get_index(),"; Pause control ",control.get_index())
 assert(overlap and (streak.get_index() < control.get_index()) == (tag == "after"))
 await RenderingServer.frame_post_draw
 var img := root.get_texture().get_image()
 assert(img.save_png("/downloads/c2001-streak-hud-layer-%s.png" % tag) == OK)
 var crop := img.get_region(Rect2i(279,56,104,56))
 crop.resize(520,280,Image.INTERPOLATE_NEAREST)
 assert(crop.save_png("/downloads/c2001-streak-hud-layer-crop-%s.png" % tag) == OK)
 quit()
