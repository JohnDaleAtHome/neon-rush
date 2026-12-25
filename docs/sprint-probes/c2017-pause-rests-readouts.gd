extends SceneTree
# C2017: the score chip flashes gold and scales up for 0.3s after a pickup, and
# the dew line does the same. update_feel stops on pause, so pausing inside that
# window froze the pulse: the pause screen kept an enlarged, gold-tinted readout.
# Usage: -- before | after
func _init(): call_deferred("run")
func run():
 var tag: String = OS.get_cmdline_user_args()[0]
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.rng.seed = 104729
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = false
 g.options.light = false
 g.options.stars = false
 g.mode = "story"
 g.level = 0
 g.start_level()
 g.spawn_time = 9999.0
 for i in range(30): g._process(1.0 / 60.0)
 g.score = 63.0
 g.distance = 122.0
 g.collected = 2
 g.update_hud()
 # A pickup in the last frames before the pause: both pulses are live.
 g.score += 12.0
 g.dew += 1
 g.update_hud()
 for i in range(3): g._process(1.0 / 60.0)
 print(tag, ": before pause chip scale ", "%.2f" % g.hud.scale.x, " tint ", g.hud.self_modulate, " dew scale ", "%.2f" % g.progress_label.scale.x)
 g.toggle_pause()
 for i in range(10): g._process(1.0 / 60.0)
 print(tag, ": paused chip scale ", "%.2f" % g.hud.scale.x, " tint ", g.hud.self_modulate, " dew scale ", "%.2f" % g.progress_label.scale.x, " dew tint ", g.progress_label.self_modulate)
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2017-pause-rests-readouts-%s.png" % tag) == OK)
 quit()
