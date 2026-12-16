extends SceneTree
# W26 cycle 725: the held-shield ring follows the shield state - visible
# while a shield is held, gone once it is spent, hidden on the kindness
# encounters, pulse feel-gated.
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
 var r = g.get("player_shield_ring")
 print("NO-SHIELD: visible=", r.visible)
 g.shield = true
 g._process(1.0/60.0)
 print("HELD: visible=", r.visible, " pos=", r.position, " player=", g.player.position)
 var scales = []
 for t in range(30):
  g._process(1.0/60.0)
  scales.append(snappedf(r.scale.x, 0.001))
 print("PULSE-FULL: min=", scales.min(), " max=", scales.max())
 g.guard = 0.0
 g.hearts = 3
 g.hurt()
 g._process(1.0/60.0)
 print("SPENT: shield=", g.shield, " visible=", r.visible)
 g.shield = true
 g.options.motion = true
 g._process(1.0/60.0)
 print("PULSE-REDUCED: scale=", r.scale, " visible=", r.visible)
 g.queue_free()
 quit(0)
