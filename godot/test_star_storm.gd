extends SceneTree
# Star-storm finale: after the Guardian is calmed the sky clears and stars
# rain for a short celebration. They are catchable for bonus score, harmless
# on a miss, and the reunion (or mission complete) arrives when the storm
# ends. Pure engine geometry; the assertions here run against the live scene.
func _init():call_deferred("run")

func open_story_fight(g) -> void:
 g.set_process(false);g.mode="story";g.level=5;g.pieces=g.PIECES.duplicate();g.start_level();g.options.sound=false;g.stop_audio()
 for t in range(30):g._process(1.0/60)

func land_hits(g, count:int) -> void:
 for n in range(count):
  g.fire_time=0;g.input_action(3)
  for t in range(18):g._process(1.0/60)

func next_open_window(g) -> void:
 g.boss_clock=4.79;g._process(0.02);g.boss_clock=7.19;g._process(0.02)
 g.lane=g.boss_lane;g.player.position.x=g.LANES[g.lane];g.boss.position.x=g.player.position.x

func first_star(g):
 for item in g.entities:
  if item.get_meta("kind")=="star": return item
 return null

func run():
 # Spawner unit behavior: paced spawns, clean completion, invalid input guard.
 var storm=load("res://scripts/star_storm.gd").new()
 assert(storm.step(-1.0).event=="invalid")
 var spawns=0
 var done_at=-1.0
 for t in range(600):
  var event=storm.step(1.0/60)
  if event.event=="spawn": spawns+=1
  if event.get("done",false):
   done_at=t/60.0
   break
 assert(spawns>=13 and spawns<=16)
 assert(done_at>4.9 and done_at<5.1)
 storm.reset()
 assert(storm.age==0.0 and storm.step(1.0/60).event=="none")

 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g);await process_frame
 g.options.buttons = true
 open_story_fight(g)
 # Window 1: two hits (cap). Window 2: the calming blow.
 g.boss_clock=2.5;g._process(0.01);g.lane=g.boss_lane;g.player.position.x=g.LANES[g.lane];g.boss.position.x=g.player.position.x
 land_hits(g,3)
 assert(g.boss_hp==1 and g.boss_hits==2)
 next_open_window(g)
 g.options.motion_system=false;g.options.motion=true
 g.hearts=2;g.guard=0.0;g.last_hit_kind="bolt";g.hurt()
 assert(g.hearts==1 and "BOLT HIT: -1 HEART" in g.pickup_feedback)
 land_hits(g,1)
 assert(not "BOLT HIT" in g.status_label.text and not "BOLT HIT" in g.pickup_feedback,"combat damage text does not cross into the safe finale")
 # Finale entry: fight won but run still live; field swept; cues cleared.
 assert(g.finale and g.running and g.boss != null)
 assert(not g.boss.get_node("EclipseRing").visible and g.boss.get_node("EclipseMask").visible)
 assert(g.guardian_aim_event=="none" and g.eclipse_ring_event=="none")
 assert(g.message.text=="THE SKY CLEARS · 5s LEFT" and g.progress_label.text=="LEFT/RIGHT UNDER STARS · SAFE TO MISS")
 assert(g.entities.is_empty())
 assert("0 stars caught · 5s left" in g.pause_guardian_summary())
 # Stars spawn during the storm with a steady position cue in reduced motion.
 g.options.light=false;g.options.motion_system=false;g.options.motion=true
 for t in range(40):g._process(1.0/60)
 var star=first_star(g)
 assert(star != null)
 assert(star.get_node("StarCore") != null and star.get_node("StarPoint") != null and star.get_node("StarTail") != null)
 var marker = star.get_meta("marker")
 # C2245: the ring brightens only for a star in the runner's own lane, so hold
 # this star in another lane for the steady-alpha checks.
 star.position.x = g.player.position.x + 2.2
 g._process(1.0/60.0)
 assert(marker.visible and is_equal_approx(marker.material_override.albedo_color.a, 0.5) and is_equal_approx(marker.scale.x, 1.0))
 assert(not star.has_meta("trail") and is_equal_approx(marker.global_position.y, 0.06))
 var previous_z: float = marker.global_position.z
 g._process(1.0/60.0)
 assert(marker.global_position.z > previous_z and is_equal_approx(marker.material_override.albedo_color.a, 0.5))
 # In the runner's lane the same ring is brighter and warmer.
 star.position.x = g.player.position.x
 g._process(1.0/60.0)
 assert(marker.material_override.albedo_color.a > 0.8 and marker.material_override.albedo_color.r > 0.9 and marker.material_override.albedo_color.b > 0.6 and marker.scale.x > 1.2)
 # C2248: the ring draws in light mode too, in a dark ochre instead of gold.
 g.options.light=true;g._process(1.0/60.0)
 assert(marker.visible and marker.material_override.albedo_color.v < 0.5)
 g.options.light=false
 # Catch: pull a star into the runner's reach; +10 and counted.
 var score_before=int(g.score)
 star.position=Vector3(g.player.position.x,1.0,-0.5)
 g._process(1.0/60)
 assert(g.finale_stars==1 and g.score>=score_before+10 and g.score<=score_before+12)
 assert(g.pickup_feedback=="+10 STARLIGHT")
 assert(g.progress_label.text=="1 STAR CAUGHT · +10 PTS")
 assert(g.message.text == "THE SKY CLEARS · 5s LEFT · LEFT/RIGHT")
 g.options.buttons = false
 g.update_hud()
 assert(g.message.text == "THE SKY CLEARS · 5s LEFT · SWIPE/← →" and g.progress_label.text == "1 STAR CAUGHT · +10 PTS")
 g.options.buttons = true
 g.update_hud()
 assert(g.hud.text.begins_with("STORY 6 / 6 · STARLIGHT\nBonus only  Pts ") and "\nStarlight " in g.hud.text and "Bridge" not in g.hud.text, "the live Story finale names Starlight instead of repeating the completed bridge tally")
 # C2236: the bonus round reads only LEFT/RIGHT, so the inert pads step aside.
 assert(g.controls.get_child(0).visible and g.controls.get_child(3).visible, "the starlight pads keep both lane moves")
 assert(not g.controls.get_child(1).visible and not g.controls.get_child(2).visible, "the jump and slide pads leave the starlight row")
 var shown_pads := 0
 for i in range(5):
  if g.controls.get_child(i).visible: shown_pads += 1
 assert(shown_pads == 2, "the starlight row is left with just the two lane pads")
 assert(g.pause_guardian_summary() == "Reunion begins after Starlight.\n%s · 1 star caught · +10 bonus pts · 5s left\nLEFT/RIGHT under stars. The bright ring is your lane. Safe to miss." % g.score_pts_text(), g.pause_guardian_summary())
 # Two on one frame are a double catch, separate from the running tally.
 var pair: Array = []
 for t in range(90):
  g._process(1.0/60)
  pair = g.entities.filter(func(item):return item.get_meta("kind")=="star")
  if pair.size() >= 2: break
 assert(pair.size() >= 2 and g.finale_stars == 1)
 for item in pair.slice(0, 2): item.position=Vector3(g.player.position.x,1.0,-0.5)
 g._process(1.0/60)
 assert(g.pickup_feedback == "DOUBLE CATCH! +20" and g.finale_stars == 3)
 assert(g.progress_label.text == "3 STARS CAUGHT · +30 PTS")
 # Miss: a star in another lane lands and vanishes without contact.
 var hearts_before=g.hearts
 var missed=null
 for t in range(150):
  g._process(1.0/60)
  missed=first_star(g)
  if missed != null and absf(missed.position.x-g.player.position.x)>1.3: break
 if missed != null:
  missed.position.y=0.3
  for t in range(20):g._process(1.0/60)
 assert(g.hearts==hearts_before)
 # One heart left: the storm still cannot hurt; it is a celebration.
 g.hearts=1;g.update_hud()
 assert(g.hud.modulate == Color.WHITE and "Bonus only" in g.hud.text and not "heart" in g.hud.text.to_lower(), "the safe star storm has no low-health warning")
 g.options.compact=false;g.update_hud()
 assert(g.hud.get_theme_font_size("font_size")==17 and not "Guardian" in g.hud.text, "the safe finale has room for the normal HUD font")
 g.options.compact=true;g.apply_options()
 assert(g.hud.get_theme_font_size("font_size")==14, "the finale still honors the smaller-text preference")
 g.options.compact=false;g.apply_options()
 # Pause freezes the storm clock.
 g.toggle_pause()
 var stars_at_pause: int = g.finale_stars
 var expected_tally := "%d %s caught" % [stars_at_pause, "star" if stars_at_pause == 1 else "stars"]
 assert("Reunion begins after Starlight." in g.message.text and expected_tally in g.message.text)
 var age=g.star_storm.age
 var run_clock: float = g.elapsed
 var paused_copy: String = g.message.text
 assert("· %ds left" % maxi(1, ceili(g.star_storm.DURATION - age)) in paused_copy and age > 1.0)
 for t in range(120):g._process(1.0/60)
 assert(g.star_storm.age==age and g.finale and g.finale_stars==stars_at_pause)
 assert(g.elapsed == run_clock and g.message.text == paused_copy)
 for destination in ["menu", "restart"]:
  assert(g.fresh_button.text == "END STARLIGHT & RESTART" and g.menu_button.text == "END STARLIGHT & GO TO MENU")
  g.request_discard(destination)
  var retained := "%d of %d bridge pieces kept." % [g.pieces.size(), g.PIECES.size()]
  if destination == "menu": retained = "Checkpoint kept: %s.\n" % g.LEVEL_NAMES[g.level] + retained
  var seconds_to_reunion: int = maxi(1, ceili(g.star_storm.DURATION - age))
  var score_note := "Score keeps %d %s (+%s pts)." % [stars_at_pause, "star" if stars_at_pause == 1 else "stars", g.format_result_number(g.starlight_points())]
  assert(g.message.text.ends_with("Keep Run: %ds to Reunion.\nEnding now skips the Reunion.\n%s\n%s" % [seconds_to_reunion, score_note, retained]))
  assert(g.fresh_button.text == "END STARLIGHT & RESTART?" if destination == "restart" else g.menu_button.text == "END STARLIGHT & EXIT?")
  assert(g.paused and g.finale and g.star_storm.age == age and g.finale_stars == stars_at_pause)
  g.on_action()
  assert(not g.paused and g.finale and g.discard_pending == "" and g.star_storm.age == age)
  g.toggle_pause()
 g.finale_stars = 0
 g.request_discard("menu")
 assert("Score keeps" not in g.message.text and "Ending now skips the Reunion." in g.message.text)
 g.finale_stars = stars_at_pause
 g.on_action()
 # Storm completes into the reunion card.
 for t in range(400):g._process(1.0/60)
 assert(not g.finale and g.action.text=="NEW JOURNEY" and g.boss==null)
 assert(g.hearts==1 and g.history[0].outcome == "reunion")
 var reunions: int = g.stats.story.reunions
 for destination in ["menu", "restart"]:
  open_story_fight(g)
  assert(g.story_discard_outcome(destination == "restart") == ("discarded for restart" if destination == "restart" else "discarded"))
  g.boss_hp = 1
  g.boss_clock = 2.5; g._process(0.01); g.lane = g.boss_lane; g.player.position.x = g.LANES[g.lane]; g.boss.position.x = g.player.position.x
  land_hits(g, 1)
  assert(g.finale and g.boss_hp == 0)
  var prior_count: int = g.history.size()
  var kept_score := int(g.score)
  g.toggle_pause()
  g.request_discard(destination)
  assert(g.history.size() == prior_count)
  g.request_discard(destination)
  g.load_stats()
  var expected := "Restarted during Starlight · Reunion skipped" if destination == "restart" else "Left during Starlight · Reunion skipped"
  assert(g.history.size() == prior_count + 1 and g.history[0].outcome == expected and g.history[0].score == kept_score)
  assert(expected in g.stats_csv() and g.stats.story.reunions == reunions and g.pieces.size() == 5)
 g.stop_audio();g.queue_free();await process_frame

 # Mission variant: the same storm closes a Mission phase 2 win.
 g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g);await process_frame
 g.set_process(false);g.mode="mission";g.options.buttons=false;g.start_level();g.options.sound=false;g.stop_audio()
 g.mission_phase=1;g.mission_time=17.9
 for t in range(30):g._process(1.0/60)
 assert(g.mission_phase==2 and g.boss != null and g.boss_hp==4)
 g.boss_clock=2.5;g._process(0.01);g.lane=g.boss_lane;g.player.position.x=g.LANES[g.lane];g.boss.position.x=g.player.position.x
 land_hits(g,2)
 assert(g.boss_hp==2 and g.boss_hits==2)
 g.toggle_pause()
 assert(g.message.text.ends_with("2 hits landed. Next opening in 4.1s."))
 var clock_at_pause: float = g.boss_clock
 g._process(0.5)
 assert(g.boss_clock == clock_at_pause and g.message.text.ends_with("Next opening in 4.1s."))
 g.toggle_pause()
 next_open_window(g)
 g.toggle_pause()
 assert(not "2 hits landed" in g.message.text and g.boss_hits==0)
 g.toggle_pause()
 land_hits(g,2)
 assert(g.finale and g.running)
 assert(g.progress_label.text == "SWIPE/← → UNDER STARS · SAFE TO MISS")
 assert(g.message.text == "THE SKY CLEARS · 5s LEFT")
 assert(g.hud.text.begins_with("MISSION 3/3 · STARLIGHT\n"))
 assert("Bonus only" in g.hud.text and not "heart" in g.hud.text.to_lower())
 g.toggle_pause()
 assert("Mission clear · Results after Starlight." in g.message.text and "0 stars caught" in g.message.text)
 assert(g.message.text.ends_with("Swipe/← → for bonus stars. The bright ring is your lane. Safe to miss."))
 g.toggle_pause()
 var live_countdown := {}
 for t in range(400):
  for item in g.entities:
   if item.get_meta("kind") == "star": item.position.x = g.player.position.x + 10.0
  g._process(1.0/60)
  if g.finale:
   var seconds_left := maxi(1, ceili(g.star_storm.DURATION - g.star_storm.age))
   live_countdown[seconds_left] = true
   assert(g.message.text == (("STARLIGHT · %ds LEFT" if seconds_left <= 3 else "THE SKY CLEARS · %ds LEFT") % seconds_left))
   assert(g.progress_label.text == "SWIPE/← → UNDER STARS · SAFE TO MISS")
 assert(not g.finale and not g.running)
 assert(live_countdown.keys() == [5, 4, 3, 2, 1], "countdown starts when the sky clears, without skipping any displayed second")
 assert(g.finale_stars == 0 and "Guardian calmed. Bonus stars are optional." in g.message.text)
 assert(g.action.text=="REPLAY MISSION")
 var missions_recorded: int = g.history.size()
 g.action.pressed.emit()
 assert(g.running and g.mode=="mission" and g.mission_phase==0 and g.mission_cores==0 and g.history.size()==missions_recorded)
 g.stop_audio();g.queue_free();await process_frame
 print("STAR_STORM_TEST_PASS spawner/entry/visual/catch/miss/harmless/pause/reunion/mission SYNTHETIC")
 quit()
