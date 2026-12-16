extends SceneTree
# W26 cycle 703: the shield bubble's save fade in reduced motion - a saved
# hit made the bubble vanish on that frame outside full motion. Captures
# the frame 0.15s into the 0.35s fade after a shield save.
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
 g.shield = true
 for t in range(6): g._process(1.0/60.0)
 g.guard = 0.0
 g.hurt()
 for t in range(9): g._process(1.0/60.0)
 print("SHIELD-POP: bubble=", g.shield_bubble != null and g.shield_bubble.visible, " alpha=", g.shield_bubble.material_override.albedo_color.a if g.shield_bubble else -1.0, " feedback='", g.pickup_feedback, "'")
 await process_frame
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
