extends SceneTree
# W26 cycle 725: a held shield was HUD-text only - after, a soft green
# ground ring marks the protection on Mochi herself. Args: <output png>.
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
 g.shield = true
 for t in range(45): g._process(1.0/60.0)
 var r = g.get("player_shield_ring")
 print("RING-SHOT: shield=", g.shield, " ring=", r.visible if r != null else "none")
 await process_frame
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
