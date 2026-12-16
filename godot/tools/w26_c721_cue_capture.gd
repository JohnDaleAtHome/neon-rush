extends SceneTree
# W26 cycle 721: a hazard action cue (DODGE) hung over the results
# menu after the run ended; after the fix the card is clean. Args: <output png>. tools/w26_c721_cue_capture.gd
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.rng.seed = 104729
 g.mode = "normal"
 g.pieces = []
 g.options.sound = false
 g.options.buttons = true
 g.options.motion_system = false
 g.options.motion = false
 g.options.light = false
 g.start_level()
 g.stop_audio()
 for t in range(600): g._process(1.0/60.0)
 print("SCOUT: speed=", g.speed, " score=", g.score, " dist=", int(g.distance), " hearts=", g.hearts, " hud=", g.get("status_label").text if g.get("status_label") != null else "?")
 await process_frame
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
