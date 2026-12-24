extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "story"
 g.level = 5
 g.pieces = g.PIECES.duplicate()
 g.start_level()
 assert(g.boss.mesh is SphereMesh)
 assert(g.boss.has_node("EclipseRing"))
 assert(g.boss.get_child_count() == 2)
 assert(g.boss.has_node("EclipseMask"))
 g.update_guardian_art(false)
 var closed = g.boss.get_node("EclipseRing").material_override.albedo_color
 g.update_guardian_art(true)
 var opened = g.boss.get_node("EclipseRing").material_override.albedo_color
 var ring_material = g.boss.get_node("EclipseRing").material_override
 var core_material = g.boss.material_override
 for tick in range(120): g.update_guardian_art(true)
 assert(g.boss.get_node("EclipseRing").material_override == ring_material)
 assert(g.boss.material_override == core_material)
 assert(closed != opened)
 # W26 cycle 694: the colorblind-safe palette carries the open window too.
 g.options.cbsafe = true
 g.update_guardian_art(false)
 g.update_guardian_art(true)
 assert(g.boss.get_node("EclipseRing").material_override.albedo_color == Color("009e73"))
 g.options.motion_system = false
 g.options.motion = true
 g.last_open = true
 g.boss_hits = 0
 g.update_hud()
 assert(g.chain_bar.color.is_equal_approx(Color("ff6a5e").lerp(Color("009e73"), 0.7)))
 g.options.cbsafe = false
 g.options.motion_system = true
 g.options.motion = false
 g.update_guardian_art(false)
 g.update_guardian_art(true)
 assert(g.boss.get_node("EclipseRing").material_override.albedo_color == Color("6fcfae"))
 g.last_open = false
 g.spawn_time = 999
 g.boss_clock = 2.5
 g._process(0.01)
 var hp_before_miss: int = g.boss_hp
 var miss_message := "Missed - line up %s" % ["left", "center", "right"][g.boss_lane]
 for move_before_impact in [false, true]:
  g.lane = (g.boss_lane + 1) % 3
  g.player.position.x = g.LANES[g.lane]
  g.fire_time = 0
  g.input_action(3)
  if move_before_impact:
   g.lane = g.boss_lane
   g.player.position.x = g.LANES[g.lane]
  for tick in range(18): g._process(1.0/60)
  assert(g.boss_hp == hp_before_miss and g.boss_hits == 0)
  assert(g.status_label.text == ("Missed - lined up now" if move_before_impact else miss_message))
 g.lane = g.boss_lane
 g.player.position.x = g.LANES[g.lane]
 for n in range(3):
  g.fire_time = 0
  g.input_action(3)
  for tick in range(18): g._process(1.0/60)
 assert(g.boss_hp == 1)
 assert(g.boss_hits == 2)
 assert("wait for next opening" in g.guardian_feedback)
 assert(g.progress_label.text == "WAIT FOR OPENING - 1 HIT LEFT")
 g.boss_clock = 4.79
 g._process(0.02)
 assert(not g.last_open)
 g.boss_clock = 7.19
 g._process(0.02)
 assert(g.last_open and g.boss_hits == 0)
 assert(g.progress_label.text == "FINAL HIT · MOVE %s, FIRE (F)" % ["LEFT", "TO CENTER", "RIGHT"][g.boss_lane])
 g.lane = g.boss_lane
 var fight_time: float = g.elapsed
 var fight_clock: float = g.boss_clock
 g.toggle_pause()
 assert("Guardian 1 / 3 · Hearts %d · %s · Time\u00a0%s" % [g.hearts, g.score_pts_text(), g.format_hud_elapsed(int(fight_time)).replace(" ", "\u00a0")] in g.message.text, g.message.text)
 assert(g.message.text.ends_with("Final hit: lined up. Tap FIRE or press F."))
 g._process(2)
 assert(g.elapsed == fight_time and g.boss_clock == fight_clock)
 g.toggle_pause()
 g.lane = (g.boss_lane + 1) % 3
 g.toggle_pause()
 assert(g.message.text.ends_with("Final hit: move %s.\nThen tap FIRE or press F." % ["left", "to center", "right"][g.boss_lane]))
 g.toggle_pause()
 g.lane = g.boss_lane
 g.player.position.x = g.LANES[g.lane]
 g.boss.position.x = g.player.position.x
 for n in range(2):
  g.fire_time = 0
  g.input_action(3)
  for tick in range(18): g._process(1.0/60)
 # The win opens the star-storm finale instead of ending instantly.
 assert(g.finale)
 for tick in range(330): g._process(1.0/60)
 assert(g.action.text == "NEW JOURNEY")
 assert(g.boss == null and g.entities.is_empty() and g.gate == null)
 assert(g.jump_scored.is_empty() and g.footprints.is_empty())
 assert(not g.running and not g.unlock and not g.pending_advance)
 assert(g.level == 0 and g.pieces.is_empty())
 assert(not g.fresh_button.visible)
 g.show_beat("Menu", "Choose", "START STORY")
 assert(g.fresh_button.visible)
 print("GUARDIAN_FEEDBACK_TEST_PASS: unchanged two-hit windows, Story HP3 to reunion, next-window cue, one reunion action")
 quit()
