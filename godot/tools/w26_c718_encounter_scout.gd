extends SceneTree
# W26 cycle 718 scout: the trapped-firefly kindness encounter - what does
# the player actually see while the beat card is up? Args: <output png>.
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.rng.seed = 104729
 g.mode = "story"
 g.level = 2
 g.pieces = ["dew", "lantern"]
 g.options.sound = false
 g.options.buttons = true
 g.options.motion_system = false
 g.options.motion = false
 g.options.light = false
 g.start_level()
 g.stop_audio()
 for t in range(18): g._process(1.0/60.0)
 g.elapsed = 26.0 - 1.0 / 60.0
 for t in range(90):
  g._process(1.0/60.0)
  if g.pending_advance: break
 for t in range(30): g._process(1.0/60.0)
 print("ENCOUNTER-SHOT: pending=", g.pending_advance, " props=", g.story_props.size(), " player visible=", g.player.visible)
 await process_frame
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
