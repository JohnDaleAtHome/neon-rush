extends SceneTree
# W26 cycle 723: the HUD best line stays pinned to the old record after
# the run passes it; after, it names the live record. Args: <output png> <frames>. tools/w26_c723_live_best_capture.gd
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
 # survive: auto-hop over low blocks is not simulated; give extra hearts
 g.hearts = 3
 for t in range(int(OS.get_cmdline_user_args()[1])):
  g.guard = 9999.0
  g._process(1.0/60.0)
 print("SCOUT: running=", g.running, " speed=", g.speed, " score=", int(g.score), " dist=", int(g.distance), " hearts=", g.hearts)
 await process_frame
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
