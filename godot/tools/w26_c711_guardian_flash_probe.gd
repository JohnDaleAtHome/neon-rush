extends SceneTree
# W26 cycle 711: guardian hit-flash probe - lands a moonlight shot in an
# open window and prints the boss body albedo and flash timer around it.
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
 g.options.motion_system = false
 g.options.motion = false
 g.options.light = false
 g.start_level()
 g.stop_audio()
 for t in range(18): g._process(1.0/60.0)
 print("BOSS valid=", is_instance_valid(g.boss), " base albedo=", g.boss.material_override.albedo_color)
 g.boss_clock = 3.0 # lane-1 window (2.4-4.8s), shield opens at 2.4
 g.boss_lane = 1
 g.boss.position.x = 0.0
 g.last_open = true # hold the shield window open for the shot
 g.input_action(3)
 print("FIRED action=", g.current_action, " running=", g.running, " shots=", g.entities.filter(func(e): return e.get_meta("kind","") == "shot").size())
 var saw_flash = false
 for t in range(300):
  g.boss_lane = 1 # the clock would walk the guardian off the shot line
  g.last_open = true # the boss clock would close it mid-probe
  g._process(1.0/60.0)
  if g.boss_flash_t > 0.0: saw_flash = true
  if t % 10 == 0 or g.boss_flash_t > 0.0:
   var shot_z = "none"
   for e in g.entities:
    if e.get_meta("kind","") == "shot": shot_z = "%.1f,%.1f" % [e.position.x, e.position.z]
   print("T+", "%.2f" % (t / 60.0), " boss_hp=", g.boss_hp, " flash_t=", "%.2f" % g.boss_flash_t, " shot=", shot_z, " albedo=", g.boss.material_override.albedo_color if is_instance_valid(g.boss) else "gone")
  if saw_flash and g.boss_flash_t == 0.0: break
 print("RESTORED albedo=", g.boss.material_override.albedo_color if is_instance_valid(g.boss) else "gone")
 quit(0)
