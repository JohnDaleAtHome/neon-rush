extends SceneTree
# W26 cycle 700: the directional hit band in reduced motion - the side
# hurt_edge overlay was feel-gated, so reduced-motion and light-mode players
# lost which side the hit came from. Captures the frames right after a
# right-side hazard hit.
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
 g.options.buttons = true
 g.options.motion_system = false
 g.options.motion = true
 g.start_level()
 g.stop_audio()
 for t in range(18): g._process(1.0/60.0)
 g.guard = 0.0
 g.hurt(1.0)
 for t in range(3): g._process(1.0/60.0)
 print("HURT-EDGE: t=", g.elapsed, " edge=", g.hurt_edge != null and g.hurt_edge.visible, " feedback='", g.pickup_feedback, "'")
 await process_frame
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
