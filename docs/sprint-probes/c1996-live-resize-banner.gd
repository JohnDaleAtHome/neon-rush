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
 g.gold_unlocked = false
 g.start_level()
 g.spawn_time = 9999.0
 for i in range(305): g._process(1.0 / 60.0)
 var before: float = g.progress_label.position.y - (g.message.position.y + g.banner_text_height())
 assert(before >= 9.0 and g.message.visible and g.progress_label.visible and g.progress_label.text.begins_with("EARN GOLD:"))
 # Same layout entry used when reapplying display preferences on focus-in.
 g.apply_options()
 var gap: float = g.progress_label.position.y - (g.message.position.y + g.banner_text_height())
 var tag := OS.get_cmdline_user_args()[0]
 print("Classic portrait: banner to Gold gap before layout ",before,", after layout ",gap)
 assert(gap >= 9.0 if tag == "after" else gap < 0.0)
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c1996-live-resize-banner-%s.png" % tag) == OK)
 g._process(1.0 / 60.0)
 var settled: float = g.progress_label.position.y - (g.message.position.y + g.banner_text_height())
 print("Gap on next gameplay update: ", settled)
 assert(settled >= 9.0)
 quit()
