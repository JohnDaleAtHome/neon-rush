extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.rng.seed = 104729
 g.mode = "story"
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = args[1] == "reduced"
 g.options.light = false
 g.options.stars = false
 g.start_level()
 g.spawn_time = 9999.0
 for i in range(40): g._process(1.0 / 60.0)
 g.hearts = 3
 g.last_hit_kind = "tall"
 g.hit_stop_active = true # Keep wall-clock hit stop out of matched capture timing.
 g.hurt(-1.0)
 g.update_hud()
 g.update_feel(1.0 / 60.0)
 var edge := g.hurt_edge as ColorRect
 assert(g.hearts == 2 and edge.visible and is_equal_approx(edge.anchor_right, 0.38))
 assert(is_equal_approx(edge.color.a, 0.3 * (0.35 - 1.0 / 60.0) / 0.35))
 assert((edge.get_index() < g.hud.get_index()) == (args[0] == "after"))
 assert((g.hurt_flash != null) == (args[1] == "full"))
 if g.hurt_flash:
  assert(g.hurt_flash.visible and is_equal_approx(g.hurt_flash.color.a, 0.22 * (0.3 - 1.0 / 60.0) / 0.3))
  assert(g.hurt_flash.get_index() < edge.get_index())
 print(args, " hit band alpha ", edge.color.a, ", band index ", edge.get_index(), ", HUD index ", g.hud.get_index())
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2005-hit-wash-readability-%s-%s.png" % [args[0], args[1]]) == OK)
 quit()
