extends SceneTree
# W26 cycle 696: the shadow-creep vignette in reduced motion - the shadow at
# 8m looms steadily where reduced motion used to show nothing.
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.rng.seed = 104729
 g.mode = "chase"
 g.options.sound = false
 g.options.buttons = true
 g.options.motion_system = false
 g.options.motion = true
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.shadow_gap = 8.0
 for t in range(3): g._process(1.0/60.0)
 var creep_a = g.shadow_creep.modulate.a if g.shadow_creep != null else -1.0
 print("CREEP: gap=", g.shadow_gap, " alpha=", creep_a, " hearts=", g.hearts)
 await process_frame
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
