extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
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
 g.options.reduced_motion = true
 g.start_level()
 g.spawn_time = 999.0
 g.boss_clock = 2.5
 g._process(0.01)
 var ready: Color = g.fire_button.modulate
 for shot in range(2):
  g.input_action(3)
  for i in range(20): g._process(1.0/60.0)
 var spent: Color = g.fire_button.modulate
 print("FIRE PROMPT: ready=",ready," spent=",spent," state=",g.progress_label.text," hits=",g.boss_hits," open=",g.last_open," bar=",g.chain_bar.color)
 if g.boss_hits != 2 or not g.last_open: quit(1); return
 await process_frame
 if root.get_viewport().get_texture().get_image().save_png(args[0]) != OK: quit(1); return
 g.boss_clock = 4.79
 g._process(0.025)
 g.boss_clock = 7.19
 g._process(0.025)
 print("FIRE REOPEN: color=",g.fire_button.modulate," hits=",g.boss_hits," open=",g.last_open," bar=",g.chain_bar.color)
 quit(0 if g.last_open and g.boss_hits == 0 and g.fire_button.modulate.g > 0.99 else 1)
