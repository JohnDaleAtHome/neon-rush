extends SceneTree
# W26 cycle 720: the results count-up - before, the run time sat at its final value while the other numbers ticked up; after, the time ticks too - every number climbs together. Before, the breakdown also sat at its
# final values while the points ticked up; after, every line ticks together
# and always adds up. Captured mid-count. Args: <output png>.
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
 g.score = 237
 g.distance = 180
 g.collected = 2
 g.chain_bonus = 20
 g.jump_bonus = 15
 g.risk_bonus = 10
 g.elapsed = 47.0
 g.hearts = 1
 g.guard = 0.0
 g.hurt()
 for t in range(30): g._process(1.0/60.0)
 print("COUNTUP-SHOT: line=", g.message.text.split("\n")[3] if g.message.text.split("\n").size() > 3 else "?")
 await process_frame
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
