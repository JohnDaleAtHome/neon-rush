extends SceneTree
# W26 cycle 711: guardian hit-flash - before, a landed hit left the guardian's
# body unchanged (burst only); after, the body flashes warm for 0.18s.
# Args: <output png> <before|after>. The boss clock and lane are pinned
# mid-window so the shot connects.
func _init(): call_deferred("run")
func run():
 var out = OS.get_cmdline_user_args()[0]
 var phase = OS.get_cmdline_user_args()[1]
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
 g.boss_clock = 3.0
 g.boss_lane = 1
 g.boss.position.x = 0.0
 g.input_action(3)
 var steps = 12 if phase == "before" else 16
 for t in range(steps):
  g.boss_clock = 3.0
  g.boss_lane = 1
  g._process(1.0/60.0)
 print("FLASH-SHOT: phase=", phase, " boss_hp=", g.boss_hp, " flash_t=", "%.2f" % g.boss_flash_t, " albedo=", g.boss.material_override.albedo_color)
 await process_frame
 quit(0 if root.get_viewport().get_texture().get_image().save_png(out) == OK else 1)
