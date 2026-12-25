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
 for i in range(374): g._process(1.0 / 60.0)
 var streak := g.shoot_star as ColorRect
 assert(is_instance_valid(streak) and streak.visible)
 var live_tip := streak.position
 print("Streak before Pause: ",live_tip)
 g.toggle_pause()
 assert(g.paused and g.action.text == "RESUME RUN")
 var tag := OS.get_cmdline_user_args()[0]
 var visible: bool = is_instance_valid(streak) and streak.visible
 print("Streak visible on Pause: ",visible)
 assert(visible == (tag == "before"))
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c1999-paused-streak-%s.png" % tag) == OK)
 for i in range(3): g._process(1.0 / 60.0)
 if tag == "before":
  assert(is_instance_valid(g.shoot_star) and streak.position != live_tip)
 else:
  assert(not is_instance_valid(g.shoot_star))
  var remaining: float = g.shoot_star_next
  assert(remaining > 0.0)
  g.toggle_pause()
  g._process(0.03)
  assert(not g.paused and g.shoot_star_next < remaining)
 quit()
