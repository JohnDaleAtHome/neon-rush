extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.motion_system = false
 g.options.motion = true
 g.options.sound = false
 g.mode = "normal"
 assert(not g.gold_unlocked and not g.stats.has("normal"))
 g.start_level()
 g.distance = 79.0
 g.score = 179
 g.collected = 2
 g.elapsed = 13.0
 g.update_hud()
 g.guard = 0.0
 g.last_hit_kind = "low"
 g.hurt()
 assert(not g.running and int(g.stats.normal.runs) == 1)
 for i in range(10): await process_frame
 print("RESULT: ", g.message.text.replace("\n", " | "))
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2095-first-run-gold-%s.png" % OS.get_cmdline_user_args()[0]) == OK)
 quit()
