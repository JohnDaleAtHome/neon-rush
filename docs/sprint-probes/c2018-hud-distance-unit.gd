extends SceneTree
# C2018: every other distance readout in the game writes the unit tight
# ("268m" - pause card, results card, best lines, browser stats). The endless
# HUD cell was the only one with a space ("268 m"), so the same number read two
# ways on two screens. Usage: -- before | after
func _init(): call_deferred("run")
func run():
 var tag: String = OS.get_cmdline_user_args()[0]
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.rng.seed = 104729
 g.options.sound = false; g.options.light = false; g.options.motion = false; g.options.stars = false
 g.mode = "normal"
 g.start_level()
 g.spawn_time = 9999.0
 for i in range(30): g._process(1.0/60.0)
 g.score = 1234.0; g.distance = 268.0; g.collected = 9
 g.update_hud()
 var row: String = str(g.hud.text.split("\n")[1])
 print(tag, ": hud row -> ", row, " | pause totals -> ", g.pause_run_totals())
 g.toggle_pause()
 var paused: String = g.message.text.replace("\n", " | ")
 print(tag, ": pause card -> ", paused.substr(0, 90))
 g.toggle_pause()
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2018-hud-distance-unit-%s.png" % tag) == OK)
 quit()
