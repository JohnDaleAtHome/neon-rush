extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion = false
 g.options.light = false
 for m in ["easy", "normal", "hard", "chase"]:
  g.mode = m
  g.stats.erase(m)
  g.start_level()
  g.score = 120
  g.distance = 60.0
  g.collected = 3
  # C2015: the results card replaces the live HUD, so a spark in flight goes too.
  g.spawn_collect_spark(g.player.position)
  assert(g.collect_sparks.size() == 1)
  g.finish_run("test")
  assert(g.collect_sparks.is_empty(), "%s run end clears an in-flight pickup spark" % m)
  var rows: PackedStringArray = g.hud.text.split("\n")
  var row := str(rows[rows.size() - 1])
  if m == "chase": row = str(rows[rows.size() - 2])
  assert(row.begins_with("Best "), "%s chip settles the best line, got: %s" % [m, g.hud.text.replace("\n", " | ")])
  assert(not row.contains("to beat best") and not row.begins_with("First run"), "%s chip drops the live wording: %s" % [m, row])
  assert(g.message.text.length() > 0 and g.message.text.contains("120"), "%s keeps the results text" % m)
 # C2024: the results card names the gap to the previous run of the mode.
 g.mode = "normal"
 g.history = [{"mode": "normal", "score": 100, "distance": 50, "treats": 2, "seconds": 10}]
 g.start_level()
 g.set_process(false)
 g.score = 220.0
 g.finish_run("test")
 assert("120 pts over your last run" in g.message.text, g.message.text)
 g.history = []
 g.start_level()
 g.set_process(false)
 g.score = 220.0
 g.finish_run("test")
 assert(not "last run" in g.message.text, g.message.text)
 # C2036: a run that meets the gold goal names the mode's gold-run count.
 g.stats["normal"] = {"best": 0, "distance": 0, "treats": 0, "runs": 0, "seconds": 0, "golds": 2}
 g.start_level()
 g.set_process(false)
 g.score = 400.0
 g.run_goal = true
 g.finish_run("test")
 assert("Gold runs: 3" in g.message.text, g.message.text)
 # Fast Retry on a terminal hit and a new best starts with no old color washes.
 g.mode = "normal"
 g.options.motion_system = false
 g.start_level()
 g.hit_stop_active = true
 g.run_best_at_start = 100
 g.score = 168
 g.spawn_whoosh(-1.0)
 g.spawn_collect_spark(g.player.position)
 var old_whoosh: Node3D = g.whooshes[0].node
 var old_spark: ColorRect = g.collect_sparks[0].node
 g.last_hit_kind = "tall"
 g.hurt(-1.0)
 var old_impact: Node3D = g.feel_bursts.back().node
 g._process(0.05)
 assert(g.gold_flash.visible and g.hurt_flash.visible and g.hurt_edge.visible)
 assert(g.shake > 0.0 and g.camera.position != g.FEEL_CAMERA_BASE)
 assert(g.hud.scale.x > 1.0 and g.hud.self_modulate != Color.WHITE)
 g.on_action()
 assert(g.running and g.run_fade.visible)
 assert(g.shake == 0.0 and g.camera.position == g.FEEL_CAMERA_BASE)
 assert(not old_impact.visible and not old_whoosh.visible and not old_spark.visible)
 assert(g.feel_bursts.size() == 1 and g.whooshes.is_empty() and g.collect_sparks.is_empty())
 for wash in [g.gold_flash, g.hurt_flash, g.hurt_edge]:
  assert(not wash.visible and wash.color.a == 0.0)
 g._process(0.1)
 assert(g.gold_flash_t == 0.0 and g.hurt_flash_t == 0.0 and g.hurt_edge_t == 0.0)
 assert(g.shake == 0.0 and g.camera.position == g.FEEL_CAMERA_BASE)
 assert(g.hud_pulse == 0.0 and g.hud.scale == Vector2.ONE and g.hud.self_modulate == Color.WHITE)
 # Restart after earning dew, and confirm that earning dew in the next run can still pulse.
 g.mode = "story"
 g.start_level()
 g.dew = 1
 g._process(0.05)
 assert(g.progress_label.scale.x > 1.0 and g.progress_label.self_modulate != Color.WHITE)
 g.toggle_pause()
 g.request_discard("restart")
 g.request_discard("restart")
 g._process(0.1)
 assert(g.running and g.dew == 0 and g.progress_pulse == 0.0 and g.progress_label.scale == Vector2.ONE and g.progress_label.self_modulate == Color.WHITE)
 g.dew = 1
 g._process(0.05)
 assert(g.progress_label.scale.x > 1.0)
 # Restart while expired magnet and spent shield are still visibly fading.
 g.magnet_time = 0.07
 g.shield = true
 g._process(0.05)
 assert(g.shield_bubble.visible and g.magnet_ring.visible)
 g.hurt()
 g._process(0.05)
 assert(not g.shield and g.magnet_time == 0.0 and g.magnet_fade_t > 0.0 and g.shield_pop_t > 0.0)
 g.toggle_pause()
 g.request_discard("restart")
 g.request_discard("restart")
 assert(not g.shield_bubble.visible and not g.magnet_ring.visible)
 g._process(0.15)
 assert(g.running and not g.shield_bubble.visible and not g.magnet_ring.visible)
 assert(g.magnet_fade_t == 0.0 and g.shield_pop_t == 0.0)
 # Reused aura meshes are fully armed again, without needing motion to reset them.
 g.options.motion = true
 g.shield = true
 g.magnet_time = 1.0
 g._process(0.05)
 assert(g.shield_bubble.visible and g.magnet_ring.visible)
 assert(g.shield_bubble.scale == Vector3.ONE and g.magnet_ring.scale == Vector3.ONE)
 assert(is_equal_approx(g.shield_bubble.material_override.albedo_color.a, 0.22))
 assert(is_equal_approx(g.magnet_ring.material_override.albedo_color.a, 0.55))
 # Restart a surviving hit instead of playing its lingering flinch into full health.
 g.options.motion = false
 g.shield = false
 g.guard = 0.0
 g.last_hit_kind = "low"
 g.hurt()
 assert(g.current_action == "HitReact" and g.react_t > 0.0 and g.hearts == 2)
 g.toggle_pause()
 g.request_discard("restart")
 g.request_discard("restart")
 assert(g.running and g.hearts == 3 and g.current_action == "Run" and g.react_t == 0.0)
 assert(g.takeoff_t == 0.0 and g.land_t == 0.0 and g.player.scale == Vector3.ONE and g.player.rotation.z == 0.0)
 g._process(0.15)
 assert(g.current_action == "Run" and g.react_t == 0.0)
 # A caught Chase run keeps its outcome title and recognizes a beaten
 # distance record, but a tie must not claim a new record.
 for meters in [900, 640, 640.8, 500]:
  g.mode = "chase"
  g.stats["chase"] = {"best":4200,"distance":640,"treats":30,"seconds":70,"runs":4}
  g.start_level()
  g.set_process(false)
  g.distance = meters
  g.score = 4300 if meters == 900 else 2600
  g.finish_run("The Shadow caught up.", "CAUGHT")
  assert(g.message.text.begins_with("CAUGHT"))
  assert(("(NEW BEST)" in g.message.text) == (meters == 900))
  assert(("New distance record: 900m" in g.message.text) == (meters == 900))
  assert(("Matched best distance: 640m" in g.message.text) == (int(meters) == 640))
  # C2080: a run short of the saved distance names the gap beside the record.
  if int(meters) == 500: assert("Best distance 640m · 140m short" in g.message.text, g.message.text)
 for tie_mode in ["easy", "normal", "hard"]:
  g.mode = tie_mode
  g.stats[tie_mode] = {"best":400,"distance":160,"treats":3,"seconds":40,"runs":1}
  g.start_level()
  g.set_process(false)
  g.distance = 160.9
  g.score = 380
  g.finish_run("A hit ended the run.")
  assert(g.message.text.begins_with(g.display_mode(tie_mode) + " RUN COMPLETE"))
  assert("Matched best distance: 160m" in g.message.text and int(g.stats[tie_mode].distance) == 160)
 for result in [[401, 161, "CLASSIC SCORE + DISTANCE RECORDS"], [400, 161, "CLASSIC DISTANCE RECORD"], [401, 160.9, "CLASSIC RUN COMPLETE"]]:
  g.mode = "normal"
  g.stats.normal = {"best":400,"distance":160,"treats":3,"seconds":40,"runs":1}
  g.start_level()
  g.set_process(false)
  g.score = result[0]
  g.distance = result[1]
  g.finish_run("A hit ended the run.")
  assert(g.message.text.get_slice("\n", 0) == result[2], g.message.text)
 print("PASS chip settles the best line after a run")
 quit()
