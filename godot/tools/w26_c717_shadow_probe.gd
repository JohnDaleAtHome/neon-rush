extends SceneTree
# W26 cycle 717: landing-spot shadow probe - prints the shadow's spread and
# alpha across a jump. It should hug the road at full strength on the
# ground, then shrink and dim with height.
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
 g.options.motion_system = false
 g.options.motion = false
 g.options.light = false
 g.start_level()
 g.stop_audio()
 for t in range(18): g._process(1.0/60.0)
 var s = g.player_shadow
 print("PRE-JUMP spread=", "%.2f" % s.scale.x, " alpha=", "%.2f" % s.material_override.albedo_color.a, " visible=", s.visible)
 g.input_action(0)
 for t in range(60):
  g._process(1.0/60.0)
  if t % 6 == 0: print("T+", "%.2f" % (t / 60.0), " height=", "%.2f" % g.height, " spread=", "%.2f" % s.scale.x, " alpha=", "%.2f" % s.material_override.albedo_color.a, " y=", "%.3f" % s.position.y)
 quit(0)
