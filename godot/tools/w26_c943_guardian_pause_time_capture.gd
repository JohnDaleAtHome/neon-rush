extends SceneTree
# Render the paused fight clock after reaching a final opening in Story and Mission.
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = true
 g.options.light = false
 g.options.buttons = true
 var story := OS.get_cmdline_user_args()[1] == "390x844"
 g.mode = "story" if story else "mission"
 if story:
  g.level = 5
  g.pieces = g.PIECES.duplicate()
 g.start_level()
 g.spawn_time = 999.0
 if not story:
  g.mission_cores = 6
  g._process(1.0 / 60.0)
  for i in range(1081): g._process(1.0 / 60.0)
  assert(g.mission_phase == 2)
 g.boss_clock = 2.5
 g._process(0.01)
 g.lane = g.boss_lane
 g.player.position.x = g.LANES[g.lane]
 g.boss.position.x = g.player.position.x
 var starting_hp: int = g.boss_hp
 for n in range(2):
  g.fire_time = 0
  g.input_action(3)
  for t in range(18): g._process(1.0 / 60.0)
 assert(g.boss_hits == 2 and g.boss_hp == starting_hp - 2 and g.last_open and not g.finale)
 g.boss_clock = 4.79
 g._process(0.02)
 g.boss_clock = 7.19
 g._process(0.02)
 g.lane = g.boss_lane
 g.player.position.x = g.LANES[g.lane]
 g.boss.position.x = g.player.position.x
 if not story:
  g.fire_time = 0
  g.input_action(3)
  for t in range(18): g._process(1.0 / 60.0)
  g.input_action(-1)
  for t in range(13): g._process(1.0 / 60.0)
 assert(g.boss_hp == 1 and g.boss_hits == (0 if story else 1) and g.last_open and not g.finale)
 assert((g.lane == g.boss_lane) == story and g.eclipse_ring_event == "none" and not g.guardian_bolt_approaching())
 g.elapsed = 22.9 if story else 69.9
 g.update_hud()
 g.stop_audio()
 g.toggle_pause()
 await process_frame
 await process_frame
 print("PAUSE ", g.message.text.replace("\n", " | "))
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
