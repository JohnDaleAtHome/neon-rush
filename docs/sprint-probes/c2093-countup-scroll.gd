extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = false
 g.options.light = false
 g.set_process(false)
 g.stats["chase"] = {"best": 8420, "distance": 640, "treats": 40, "seconds": 300, "runs": 9, "golds": 1}
 g.mode = "chase"
 g.start_level()
 g.score = 8120; g.distance = 512.0; g.collected = 14; g.elapsed = 241.0
 g.chain_bonus = 25; g.jump_bonus = 15; g.risk_bonus = 15
 g.closest_shadow_gap = 6.1; g.shadow_reliefs = 5
 g.near_miss_total = 12; g.best_near_miss_streak = 4
 g.finish_run("A tall block caught you.", "RUN OVER", "Tall block. Switch lanes.")
 for i in range(8): await process_frame
 assert(g.summary_scrolls() and g.summary_cue.visible and g.beat_countup_target == 8120)
 g.summary_cue.pressed.emit()
 var offset := int(g.summary_scroll.scroll_vertical)
 var lines := int(g.message.get_line_count())
 assert(offset > 0)
 g._process(0.2)
 g.panel.modulate.a = 1.0
 for i in range(5): await process_frame
 print("OFFSET: ", offset, " -> ", g.summary_scroll.scroll_vertical, "; lines: ", lines, " -> ", g.message.get_line_count())
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2093-countup-scroll-%s.png" % OS.get_cmdline_user_args()[0]) == OK)
 quit()
