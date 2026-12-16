extends SceneTree
# W26 cycle 719: results count-up probe - the breakdown used to sit at its
# final values while the points ticked up. Prints the beat text mid-count
# and after the count settles; the lines must add up at both.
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
 g.hearts = 1
 g.guard = 0.0
 g.hurt()
 for t in range(30): g._process(1.0/60.0)
 print("MID-COUNT:")
 print(g.message.text)
 for t in range(60): g._process(1.0/60.0)
 print("SETTLED:")
 print(g.message.text)
 quit(0)
