extends SceneTree
# Render the Chase warning at a fixed 5.9m with all three hearts left.
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 seed(104729)
 g.rng.seed = 104729
 g.mode = "chase"
 g.options.sound = false
 g.options.buttons = true
 g.options.motion_system = false
 g.options.motion = true
 g.options.light = false
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.distance = 125.0
 g.collected = 5
 for t in range(55): g._process(1.0/60.0)
 g.shadow_gap = 5.9
 g.update_hud()
 await process_frame
 print("HUD ", g.hud.get_minimum_size(), " ", g.hud.text.replace("\n", " | "))
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
