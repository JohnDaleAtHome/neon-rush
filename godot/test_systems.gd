extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 g.start_level()
 g.shield = true
 g.hurt()
 assert(g.running and not g.shield)
 g.guard = 0
 g.hurt()
 assert(not g.running and g.stats.normal.runs >= 1)
 g.start_level()
 for i in range(3):
  var orb = g.box(Vector3.ONE,Vector3(0,1,0),Color.WHITE)
  orb.set_meta("kind","orb")
  g.entities.append(orb)
  g._process(0.01)
  if i == 1:
   var chain_on_pause: float = g.chain_time
   g.toggle_pause()
   assert("1 treat to magnet (%.1fs)" % chain_on_pause in g.message.text)
   g._process(2.0)
   assert(g.chain == 2 and g.chain_time == chain_on_pause and g.magnet_time == 0.0)
   g.toggle_pause()
 assert(g.collected == 3 and g.chain_bonus == 25 and g.magnet_time > 0)
 # The shield pickup wears its authored bubble-and-charm visual.
 g.shield_time = 0.01
 g._process(0.02)
 var shield_pickup = null
 for item in g.entities:
  if item.get_meta("kind") == "shield": shield_pickup = item
 assert(shield_pickup != null and shield_pickup.mesh == null)
 assert(shield_pickup.has_node("ShieldPickupBubble") and shield_pickup.has_node("ShieldPickupCore") and shield_pickup.has_node("ShieldPickupRim"))
 assert(shield_pickup.get_node("ShieldPickupCore").material_override.emission == Color("6cffb9"))
 g.toggle_pause()
 var score = g.score
 var magnet_on_pause: float = g.magnet_time
 assert("Magnet %.1fs" % magnet_on_pause in g.message.text and not "Chain" in g.message.text)
 g._process(2)
 assert(g.score == score and g.magnet_time == magnet_on_pause)
 g.toggle_pause()
 g._process(0.01)
 assert(g.magnet_time < magnet_on_pause)
 g.magnet_time = 0.0
 g.toggle_pause()
 assert(not "Magnet" in g.message.text and not "Chain" in g.message.text)
 g.toggle_pause()
 g.return_menu()
 g.open_settings()
 g.open_stats()
 g.export_stats("JSON")
 g.export_stats("CSV")
 g.mode = "story"
 g.level = 0
 g.pieces = []
 g.start_level()
 g.running = true
 g.dew = 2
 g.spawn_time = 999.0
 for drop in [3, 4]:
  var dew_drop = g.box(Vector3.ONE, Vector3(0,1,0), Color.WHITE)
  dew_drop.set_meta("kind", "orb")
  g.entities.append(dew_drop)
  g._process(0.01)
  assert(g.dew == drop and g.status_label.text == g.pickup_feedback)
  if drop == 3:
   assert(g.pickup_feedback == "HALFWAY TO THE MOON DEW VIAL" and g.pickup_feedback_time == 1.8)
  else:
   assert(g.pickup_feedback == "MOON DEW VIAL: 4 / 6 FULL" and g.pickup_feedback_time < 1.8)
 var fifth_dew = g.box(Vector3.ONE,Vector3(0,1,0),Color.WHITE)
 fifth_dew.set_meta("kind","orb")
 g.entities.append(fifth_dew)
 g._process(0.01)
 assert(g.dew == 5 and g.pickup_feedback == "ONE MORE DEW!", "the fifth dew drop names the last one")
 g.mode = "mission"
 g.options.banners = true
 g.options.buttons = false
 g.start_level()
 assert(g.message.text.split("\n") == PackedStringArray(["Gather 6 mochi to open the Frost Crossing.", "Hits cost hearts. Then the Guardian wakes.", "Low blocks: swipe up or Space."]) and g.banner_time == 7.0, "Mission opens with the goal and a usable gesture or keyboard cue")
 g.options.buttons = true
 g.start_level()
 assert(g.message.text.split("\n") == PackedStringArray(["Gather 6 mochi to open the Frost Crossing.", "Hits cost hearts. Then the Guardian wakes.", "Low blocks: JUMP or Space."]) and g.banner_time == 7.0, "Mission teaches the active on-screen button without changing banner duration")
 for mochi in range(1, 5):
  var gathered = g.box(Vector3.ONE, Vector3(0, 1, 0), Color.WHITE)
  gathered.set_meta("kind", "orb")
  g.entities.append(gathered)
  g._process(0.01)
  assert(g.mission_cores == mochi and g.mission_phase == 0)
  assert(g.hud.text.begins_with("MISSION 1/3 · MOCHI\n"))
  if mochi == 3:
   assert(g.pickup_feedback == "3 MORE MOCHI TO OPEN THE CROSSING" and g.status_label.text == g.pickup_feedback, "third mochi explains what is left to open the crossing")
  elif mochi == 4:
   assert(g.pickup_feedback == "4 OF 6 MOCHI FOUND" and g.status_label.text == g.pickup_feedback, "a fourth pickup updates the live halfway cue")
   assert(g.pickup_feedback_time < 1.8, "an already visible reminder is not restarted")
  else:
   assert(g.pickup_feedback != "3 MORE MOCHI TO OPEN THE CROSSING", "only the third pickup starts the halfway cue")
 var fifth = g.box(Vector3.ONE,Vector3(0,1,0),Color.WHITE)
 fifth.set_meta("kind","orb")
 g.entities.append(fifth)
 g._process(0.01)
 assert(g.mission_cores == 5 and g.pickup_feedback == "ONE MORE MOCHI!", "the fifth mochi names the last one")
 g.pickup_feedback = ""
 g.pickup_feedback_time = 0.0
 g.mission_cores = 4
 g.update_hud()
 assert(g.progress_label.text == "2 MOCHI TO OPEN FROST CROSSING" and is_equal_approx(g.chain_bar.size.x, 120.0))
 g.mission_cores = 5
 g.update_hud()
 assert(g.progress_label.text == "LAST MOCHI OPENS FROST CROSSING" and g.status_label.text.is_empty())
 assert(g.chain_bar.position.y > g.progress_label.position.y and g.story_back.get_rect().encloses(g.chain_bar.get_rect()), "gathering meter is under its caption")
 g.mission_cores = 5
 g.hearts = 1
 var sixth = g.box(Vector3.ONE, Vector3(0,1,0), Color.WHITE)
 sixth.set_meta("kind", "orb")
 g.entities.append(sixth)
 g._process(0.016)
 assert(g.mission_cores == 6 and g.mission_phase == 0)
 g.toggle_pause()
 assert("All six mochi found.\nFrost crossing starts on resume.\nLast heart ·" in g.message.text)
 assert(g.message.text.ends_with("Arches: SLIDE or Down.\nLow blocks: JUMP or Space."))
 g.on_action()
 g.options.buttons = false
 g.toggle_pause()
 assert(g.message.text.ends_with("Arches: swipe down or Down key.\nLow blocks: swipe up or Space."))
 g.on_action()
 g.options.buttons = true
 g.toggle_pause()
 assert(g.mission_cores == 6 and g.mission_phase == 0)
 var pickup_time: float = g.elapsed
 g._process(1.0)
 assert(g.mission_phase == 0 and g.elapsed == pickup_time)
 g.on_action()
 g._process(0.016)
 assert(g.mission_phase == 1 and g.mission_time == 0.0)
 assert(g.hud.text.begins_with("MISSION 2/3 · FROST\n"))
 assert(g.message.text == "Arches: SLIDE or Down.\nLow blocks: JUMP or Space." and g.banner_time == 4.0, "the frost phase pairs both hazards with their controls for four seconds")
 g.toggle_pause(); g.toggle_pause()
 assert(g.message.text == "Arches: SLIDE or Down.\nLow blocks: JUMP or Space." and g.banner_time == 4.0, "resuming restores the opening controls without restarting the timer")
 g.banner_time = 0.01
 g._process(0.02)
 assert(g.message.text == "Arches: SLIDE or Down.\nLow blocks: JUMP or Space.", "the frost hint keeps the button and keyboard inputs after its banner")
 g.options.buttons = false
 g.update_hud()
 assert(g.message.text == "Arches: swipe down or Down key.\nLow blocks: swipe up or Space.", "gesture layout keeps the same swipe and keyboard hints after the opening banner")
 g.options.buttons = true
 g.update_hud()
 assert(g.message.text == "Arches: SLIDE or Down.\nLow blocks: JUMP or Space.")
 assert(g.status_label.text == "SIX MOCHI FOUND · CROSSING OPEN", "the handoff confirms the pickup goal and identifies the open crossing")
 g.pickup_feedback = ""
 g.pickup_feedback_time = 0.0
 g.mission_time = 8.9
 g._process(0.01)
 assert(g.pickup_feedback != "HALFWAY TO THE GUARDIAN", "no frost midpoint notice before 9s")
 g.mission_time = 9.0
 g._process(0.01)
 assert(g.pickup_feedback == "HALFWAY TO THE GUARDIAN", "the frost crossing names its midpoint")
 g.pickup_feedback = ""
 g.pickup_feedback_time = 0.0
 g._process(0.01)
 assert(g.pickup_feedback != "HALFWAY TO THE GUARDIAN", "the frost midpoint notice fires once")
 g.mission_time = 9.0
 g.update_hud()
 assert(g.progress_label.text == "FROST CROSSING · GUARDIAN IN 9s" and is_equal_approx(g.chain_bar.size.x, 90.0))
 assert(g.chain_bar.position.y > g.progress_label.position.y and g.story_back.get_rect().encloses(g.chain_bar.get_rect()), "survival meter is under its caption")
 for checkpoint in [[14.9, "FROST CROSSING · GUARDIAN IN 4s"], [15.0, "GUARDIAN WAKES IN 3s"], [16.2, "GUARDIAN WAKES IN 2s"], [17.9, "GUARDIAN WAKES IN 1s"]]:
  g.mission_time = checkpoint[0]
  g.update_hud()
  assert(g.mission_phase == 1 and g.progress_label.text == checkpoint[1], "the last three seconds name the next stage without starting it")
 g._process(18.1)
 assert(g.mission_phase == 2 and g.boss != null)
 assert(g.message.text == "Match its lane: LEFT/RIGHT or ←/→.\nFIRE or F: 2 hits per shield opening." and g.banner_time == 5.0, "the Mission guardian wake teaches alignment, timing and the hit cap")
 var wake_instructions: String = g.message.text
 g.toggle_pause();g.toggle_pause()
 assert(g.message.text == wake_instructions and g.banner_time == 5.0, "resuming restores the active Guardian instructions without restarting the banner")
 g.banner_time = 0.0
 g.toggle_pause();g.toggle_pause()
 assert(g.message.text.is_empty(), "resuming does not bring back expired Guardian instructions")
 g.update_hud()
 assert(g.chain_bar.visible and g.hud.get_rect().encloses(g.chain_bar.get_rect()), "the guardian HP meter sits inside its numeric HUD chip")
 assert(g.chain_bar.position.x == g.hud.position.x + 10.0 and is_equal_approx(g.chain_bar.size.x, 116.0))
 g.boss_hp = 2
 g.update_hud()
 assert(g.hud.get_rect().encloses(g.chain_bar.get_rect()) and is_equal_approx(g.chain_bar.size.x, 58.0), "half HP shows half a bar in the same chip")
 g.boss_hp = 4
 g.options.motion = true
 g.apply_options()
 assert(g.animator.speed_scale == 0)
 g.options.motion = false
 g.apply_options()
 g.options.buttons = false
 var saved_tap: bool = g.options.tap
 g.options.tap = false
 g.start_level()
 g.mission_cores = 6
 g._process(1.0/60.0)
 assert(g.mission_phase == 1 and not g.controls.visible)
 assert(g.message.text == "Arches: swipe down or Down key.\nLow blocks: swipe up or Space." and g.banner_time == 4.0)
 var press := InputEventScreenTouch.new()
 press.pressed = true
 press.position = Vector2(145, 300)
 g._input(press)
 var swipe := InputEventScreenDrag.new()
 swipe.position = press.position + Vector2(0, 65)
 g._input(swipe)
 assert(g.slide_time > 0.0 and g.touch_moved)
 swipe.position = press.position
 g._input(swipe)
 assert(g.velocity > 0.0 and g.touch_moved)
 press.pressed = false
 g._input(press)
 assert(not g.touch_active)
 g.mission_time = 18.0
 g._process(1.0/60.0)
 assert(g.mission_phase == 2 and g.banner_time == 5.0 and g.fire_button.visible)
 assert(g.message.text == "Match its lane: swipe left/right or ←/→.\nFIRE or F: 2 hits per shield opening.")
 g.options.buttons = true
 g.options.tap = saved_tap
 g.mode = "story"
 g.level = 3
 g.pieces = g.PIECES.slice(0,3)
 g.save_checkpoint()
 g.level = 0
 g.pieces = []
 g.load_checkpoint()
 assert(g.level == 3 and g.pieces.size()==3)
 var f = FileAccess.open("user://journey.json",FileAccess.WRITE)
 f.store_string('{"level":2,"pieces":["fake","fake"]}')
 f.close()
 g.level = 0
 g.pieces = []
 g.load_checkpoint()
 assert(g.level == 0 and g.pieces.is_empty())
 g.save_checkpoint()
 for distance_mode in ["normal", "daily"]:
  g.mode=distance_mode;g.start_level()
  g.distance=150.0 if distance_mode=="daily" else 125.0
  g.collected=5
  g.update_hud()
  assert(g.chain_bar.visible and is_equal_approx(g.chain_bar.size.x,90.0),"distance objective still fills halfway")
  assert(g.chain_bar.position.y>g.progress_label.position.y and g.story_back.get_rect().encloses(g.chain_bar.get_rect()),"distance objective meter sits under its caption")
 print("PASS shields, one-hit endless, chains, magnet, pause score, settings/stats/exports, mission phases, reduced motion, checkpoint, corrupt save")
 g.queue_free()
 await process_frame
 quit()
