extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = true
 g.set_process(false)
 g.mode = args[1]
 g.start_level()
 g.shield = true
 g.score = 820
 g.distance = 140.0
 g.collected = 5
 g.elapsed = 26.0
 g.shadow_gap = 4.2
 g.magnet_time = 1.4
 g.chain = 2
 g.chain_time = 3.0
 g.update_hud()
 g.toggle_pause()
 g.panel.modulate.a = 1.0
 g._process(0.1)
 assert(g.paused and is_equal_approx(g.magnet_time, 1.4) and is_equal_approx(g.chain_time, 3.0))
 for i in range(12): await process_frame
 if args.size() > 2 and is_instance_valid(g.summary_scroll) and g.summary_scroll.visible:
  g.summary_scroll.scroll_vertical = int(g.summary_scroll.get_v_scroll_bar().max_value)
  for i in range(4): await process_frame
 print("PAUSE: ", g.message.text.replace("\n", " | "))
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2092-pause-bonus-%s.png" % "-".join(args)) == OK)
 quit()
