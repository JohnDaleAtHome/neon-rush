extends SceneTree
# W26 cycle 716 scout: the finale's first seconds - what does the guardian
# look like once the star storm begins? Args: <output png>.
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
 g.options.motion = false
 g.options.light = false
 g.start_level()
 g.stop_audio()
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
 print("FINALE-SHOT: finale=", g.finale, " boss valid=", is_instance_valid(g.boss), " albedo=", g.boss.material_override.albedo_color if is_instance_valid(g.boss) else "gone")
 await process_frame
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
