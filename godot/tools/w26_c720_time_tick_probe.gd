extends SceneTree
# W26 cycle 720: results count-up probe - the run time used to sit at its
# final value while the points/distance/treats ticked up. Prints the beat
# text mid-count and settled; the time must tick with the same ease.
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
 g.elapsed = 47.0
 g.hearts = 1
 g.guard = 0.0
 g.hurt()
 for t in range(30): g._process(1.0/60.0)
 var f = clampf(g.beat_countup_t, 0.0, 1.0)
 var e = 1.0 - (1.0 - f) * (1.0 - f)
 print("MID-COUNT (frac %.2f, expected time %s):" % [f, g.fmt_playtime(int(round(47 * e)))])
 print(g.message.text)
 for t in range(120): g._process(1.0/60.0)
 print("SETTLED:")
 print(g.message.text)
 quit(0)
