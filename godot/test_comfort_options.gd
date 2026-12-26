extends SceneTree
# W19 comfort options: the acceptance bar is option tests.
# Covers the three plan items: reduced motion gating the W16 game feel,
# the left/right hand layout option moving the touch-control cluster,
# and the colorblind-safe hazard palette remap (W19 addition).
func _init(): call_deferred("run")

func run():
 var g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(6): await process_frame

 # 1. reduced motion gates hit-stop, shake and bursts (feel_allowed chain)
 g.options.light = false
 g.options.motion_system = false
 g.options.motion = true
 assert(g.reduced_motion(), "motion reduced flag reads back")
 assert(not g.feel_allowed(), "feel disabled under reduced motion")
 g.spawn_burst(Vector3.ZERO, Color.WHITE, 4)
 assert(g.feel_bursts.is_empty(), "no burst spawns under reduced motion")
 g.hit_stop(0.05)
 assert(not g.hit_stop_active, "no hit-stop under reduced motion")
 g.shake = 0.5
 g.update_feel(0.016)
 assert(g.shake == 0.0, "shake forced to zero under reduced motion")
 g.options.motion = false
 assert(g.feel_allowed(), "feel enabled at full motion")
 g.spawn_burst(Vector3.ZERO, Color.WHITE, 4)
 assert(g.feel_bursts.size() == 1, "burst spawns at full motion")
 g.feel_bursts[0].node.queue_free()
 g.feel_bursts.clear()

 # Switching either comfort control retires already-visible motion-only art.
 g.set_process(false)
 for opt in ["light", "motion"]:
  g.options.light=false;g.options.motion=false
  g.mode="normal";g.start_level()
  g.spawn_score_pop(Vector3(0,2,0), "+50", Color.WHITE)
  g.spawn_burst(Vector3.ZERO, Color.WHITE, 4)
  g.spawn_whoosh(1)
  var pop: Label3D = g.score_pops[0].node
  var burst: Node3D = g.feel_bursts.back().node
  assert(pop.visible and burst.visible and not g.whooshes.is_empty())
  g.toggle_pause()
  g.options[opt]=true;g.apply_options()
  assert(g.score_pops.is_empty() and g.feel_bursts.is_empty() and g.whooshes.is_empty())
  assert(not pop.visible and not burst.visible, "retire effects in the same frame")
  g.toggle_pause();g.update_feel(0.016)
  assert(g.score_pops.is_empty() and g.feel_bursts.is_empty())
  g.options[opt]=false;g.apply_options()
  assert(g.score_pops.is_empty(), "enabling motion does not revive stale pop-ups")

 # 2. hand option shifts the touch-control cluster
 var size = g.get_viewport().get_visible_rect().size
 g.options.hand = "center"
 g.adapt_layout()
 var center_mid = (g.controls.offset_left + g.controls.offset_right) / 2.0
 assert(absf(center_mid - size.x / 2.0) < 2.0, "center hand keeps cluster centered: %s" % center_mid)
 g.options.hand = "left"
 g.adapt_layout()
 var left_mid = (g.controls.offset_left + g.controls.offset_right) / 2.0
 assert(left_mid < size.x * 0.45, "left hand moves cluster to the left third: %s" % left_mid)
 g.options.hand = "right"
 g.adapt_layout()
 var right_mid = (g.controls.offset_left + g.controls.offset_right) / 2.0
 assert(right_mid > size.x * 0.55, "right hand moves cluster to the right third: %s" % right_mid)
 g.options.hand = "center"
 g.adapt_layout()

 # 3. colorblind-safe palette remaps hazard bodies and cue labels
 g.options.cbsafe = false
 var base_low = g.hazard_color("low")
 var base_beam = g.hazard_color("beam")
 var base_tall = g.hazard_color("tall")
 g.options.cbsafe = true
 var safe_low = g.hazard_color("low")
 var safe_beam = g.hazard_color("beam")
 var safe_tall = g.hazard_color("tall")
 assert(safe_low != base_low and safe_beam != base_beam and safe_tall != base_tall, "safe palette differs on all three hazard kinds")
 assert(safe_low == Color("f0e442") and safe_beam == Color("56b4e9") and safe_tall == Color("d55e00"), "safe palette is the Okabe-Ito-derived set")
 # the three safe kinds stay mutually distinct
 assert(safe_low != safe_beam and safe_beam != safe_tall and safe_low != safe_tall, "safe kinds mutually distinct")
 # Both an approaching hazard and a new spawn follow the chosen palette.
 g.set_process(false)
 g.options.light = false
 g.options.cbsafe = false
 g.mode = "normal"
 g.start_level()
 g.spawn_wave()
 var hazard: MeshInstance3D = g.entities[0]
 var kind: String = hazard.get_meta("kind")
 var cue: Label3D = hazard.get_meta("action_cue")
 var original_tint: Color = cue.modulate
 var original_position: Vector3 = hazard.position
 g.toggle_pause()
 g.options.cbsafe = true
 g.apply_options()
 assert(cue.modulate != original_tint and cue.modulate == g.hazard_color(kind))
 assert(hazard.material_override.albedo_color == cue.modulate and hazard.position == original_position)
 g.toggle_pause()
 var prior_count: int = g.entities.size()
 g.spawn_wave()
 var new_hazard: MeshInstance3D = g.entities[prior_count]
 assert(new_hazard.get_meta("action_cue").modulate == g.hazard_color(new_hazard.get_meta("kind")))
 g.options.cbsafe = false
 g.apply_options()
 assert(hazard.material_override.albedo_color == original_tint and cue.modulate == original_tint)
 # The Meadow's textured bale keeps its world art while the JUMP label changes.
 g.mode = "story"
 g.level = 0
 g.pieces = []
 g.start_level()
 g.spawn_wave()
 var bale: MeshInstance3D = g.entities[0]
 assert(bale.get_meta("kind") == "low")
 var bale_mat: StandardMaterial3D = bale.material_override
 var bale_tint := bale_mat.albedo_color
 g.options.cbsafe = true
 g.apply_options()
 assert(bale.material_override == bale_mat and bale_mat.albedo_texture != null and bale_mat.albedo_color == bale_tint)
 assert(bale.get_meta("action_cue").modulate == safe_low)
 g.options.cbsafe = false

 # The same clean slide earns no bonus across motion settings. Comfort
 # confirmations stay steady and do not replace live survival feedback.
 for appearance in [[false, true], [true, false], [false, false]]:
  slide_fixture(g, appearance[0], appearance[1], false)
 slide_fixture(g, true, false, true)
 print("PASS test_comfort_options")
 quit()

func slide_fixture(g, light: bool, reduced: bool, show_impact: bool):
 g.set_process(false)
 g.mode="story";g.level=2;g.pieces=g.PIECES.slice(0,2)
 g.options.light=light;g.options.motion_system=false;g.options.motion=reduced;g.options.sound=false
 g.start_level();g.spawn_time=999.0
 for i in range(48): g._process(1.0/60.0)
 g.banner_time=0.0;g.story_line_time=0.0
 if show_impact:
  g.pickup_feedback="SHIELD SAVED YOU";g.pickup_feedback_time=1.2
 var beam = g.box(Vector3(1.4,0.4,1.2),Vector3(0,1.65,-1.5),Color.WHITE)
 beam.set_meta("kind","beam");beam.set_meta("lane",1);g.entities.append(beam)
 g.input_action(2)
 for i in range(35):
  g._process(1.0/60.0)
  if g.jump_scored.has(beam.get_instance_id()): break
 assert(g.jump_scored.has(beam.get_instance_id()) and g.running and g.hearts==3 and g.jump_bonus==0 and g.risk_bonus==0)
 assert(g.score_pops.any(func(pop): return pop.node.text == "LIMBO!") == (not light and not reduced))
 assert(g.status_label.text == ("HIT BLOCKED · SHIELD USED" if show_impact else "CLEAN SLIDE" if light or reduced else ""))
 if not show_impact and (light or reduced):
  for i in range(66): g._process(1.0/60.0)
  assert(g.status_label.text != "CLEAN SLIDE", "the cue expires and does not restart after the same beam")
