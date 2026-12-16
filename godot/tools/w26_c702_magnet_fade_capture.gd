extends SceneTree
# W26 cycle 702: the magnet aura's fade-out in reduced motion - the ring
# used to pop out of existence the frame the magnet expired. Captures the
# frame 0.2s into the 0.4s fade.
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
 g.magnet_time = 0.05
 for t in range(6): g._process(1.0/60.0)
 for t in range(12): g._process(1.0/60.0)
 print("MAGNET-FADE: ring=", g.magnet_ring != null and g.magnet_ring.visible, " alpha=", g.magnet_ring.material_override.albedo_color.a if g.magnet_ring else -1.0, " feedback='", g.pickup_feedback, "'")
 await process_frame
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
