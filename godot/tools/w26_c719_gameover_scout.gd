extends SceneTree
# W26 cycle 719 scout: the endless game-over beat - check for stale run-loop
# state (shadow, squash) while the card is up. Args: <output png>.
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
 for t in range(18): g._process(1.0/60.0)
 g.hearts = 1
 g.guard = 0.0
 g.hurt()
 for t in range(30): g._process(1.0/60.0)
 var s = g.get("player_shadow")
 print("OVER-SHOT: running=", g.running, " shadow visible=", s.visible if s != null else "none", " scale=", g.player.scale)
 await process_frame
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
