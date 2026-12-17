extends SceneTree
# Inspect the Guardian shield ring after the actual calming shot.
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.rng.seed = 104729
 g.mode = "story"
 g.level = 5
 g.pieces = g.PIECES.duplicate()
 g.options.sound = false
 g.options.buttons = true
 g.options.motion_system = false
 g.options.motion = true
 g.options.light = false
 g.start_level()
 g.stop_audio()
 g.boss_clock = 3.0
 for t in range(18): g._process(1.0/60.0)
 g.boss_hp = 1
 g.boss_clock = 3.0
 g.boss_lane = 1
 g.boss.position.x = 0.0
 g.input_action(3)
 for t in range(150):
  g.boss_clock = 3.0
  g.boss_lane = 1
  g._process(1.0/60.0)
  if g.finale: break
 for t in range(45): g._process(1.0/60.0)
 assert(g.finale and is_instance_valid(g.boss))
 g.boss.position = Vector3(-2.6, 1.8, -8.0)
 print("RING ", g.boss.get_node("EclipseRing").visible)
 await process_frame
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
