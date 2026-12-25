extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.animator.callback_mode_process = AnimationMixer.ANIMATION_CALLBACK_MODE_PROCESS_MANUAL
 seed(8128)
 g.rng.seed = 104729
 g.mode = "story"
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = false
 g.options.light = false
 g.options.stars = false
 g.start_level()
 g.spawn_time = 9999.0
 for i in range(30):
  g._process(1.0 / 60.0)
  g.animator.advance(1.0 / 60.0)
 g.hit_stop_active = true
 g.last_hit_kind = "low"
 g.hurt()
 for i in range(8):
  g._process(1.0 / 60.0)
  g.animator.advance(1.0 / 60.0)
 assert(g.current_action == "HitReact" and g.hearts == 2)
 g.toggle_pause()
 g.request_discard("restart")
 g.request_discard("restart")
 for i in range(9):
  g._process(1.0 / 60.0)
  g.animator.advance(1.0 / 60.0)
 var tag := OS.get_cmdline_user_args()[0]
 print("Pose 150ms into fresh run: ",g.current_action,"; prior flinch time ",g.react_t,"; hearts ",g.hearts)
 assert(g.running and g.hearts == 3 and g.current_action == ("HitReact" if tag == "before" else "Run"))
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2012-restart-fresh-run-pose-%s.png" % tag) == OK)
 quit()
