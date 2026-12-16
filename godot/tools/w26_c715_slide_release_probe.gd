extends SceneTree
# W26 cycle 715: slide-release stretch probe - prints the player scale around
# a slide. The slide entry squashes (c714); the release now springs back.
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.rng.seed = 104729
 g.mode = "story"
 g.level = 0
 g.pieces = []
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = false
 g.options.light = false
 g.start_level()
 g.stop_audio()
 for t in range(18): g._process(1.0/60.0)
 print("PRE-SLIDE scale=", g.player.scale)
 g.input_action(2)
 for t in range(55):
  g._process(1.0/60.0)
  print("T+", "%.2f" % (t / 60.0), " action=", g.current_action, " scale_y=", "%.3f" % g.player.scale.y, " squash_t=", "%.2f" % g.squash_t, " slide_t=", "%.2f" % g.slide_time)
 quit(0)
