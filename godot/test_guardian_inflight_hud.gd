extends SceneTree
func _init():call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate();root.add_child(g);await process_frame;g.set_process(false)
 g.options.buttons=true
 g.mode="story";g.level=5;g.pieces=g.PIECES.duplicate();g.start_level();g.options.sound=false;g.stop_audio()
 g._process(1.0/60)
 assert(g.message.text=="BOLT AIM: CENTER - LEFT/RIGHT OR JUMP" and g.progress_label.text=="SHIELD CLOSED · JUMP/SPACE NEAR BOLT")
 assert(g.guardian_shield_cue()=="SHIELD CLOSED - LINE UP LEFT", "the quiet Story cue names the Guardian lane")
 var original_lane: int = g.lane
 g.lane=g.boss_lane
 var original_x: float = g.player.position.x
 g.player.position.x = g.boss.position.x + 1.4
 assert(g.guardian_shield_cue()=="SHIELD CLOSED · FINISH LINING UP", "selecting the lane does not align an off-center runner")
 g.player.position.x = g.boss.position.x
 assert(g.guardian_shield_cue()=="LINED UP · WAIT TO FIRE", "the quiet Story cue confirms alignment")
 g.player.position.x = original_x
 g.lane=original_lane
 g.options.buttons=false;g.update_hud()
 assert(g.progress_label.text=="SHIELD CLOSED · SWIPE UP/SPACE NEAR BOLT")
 g.options.buttons=true;g.update_hud()
 g.toggle_pause()
 assert(g.message.text.ends_with("Bolt aims center. As it nears:\nLEFT/RIGHT (← →) or JUMP/Space."))
 g.toggle_pause()
 g.options.buttons=false;g.toggle_pause()
 assert(g.message.text.ends_with("Bolt aims center. As it nears:\nSide swipe/← → or swipe up/Space."))
 var aim_at_pause: float = g.boss_clock
 g._process(0.5)
 assert(g.boss_clock == aim_at_pause and g.guardian_aim_event == "warning")
 g.toggle_pause()
 g.options.buttons=true
 g.lane=2
 for t in range(38):g._process(1.0/60)
 assert(g.guardian_aim_event=="warning" and g.guardian_aim.target_lane==1)
 assert(g.message.text=="SHIELD CLOSED - WAIT" and g.progress_label.text=="BOLT AIM: CENTER - STAY CLEAR")
 for t in range(52):g._process(1.0/60)
 assert(not g.last_open and g.guardian_aim_event=="released" and g.approaching_guardian_bolt_lane()==1)
 assert(g.message.text=="BOLT IN CENTER - STAY CLEAR" and g.progress_label.text=="SHIELD CLOSED - WAIT")
 g.toggle_pause()
 assert(g.message.text.ends_with("Bolt in center: stay clear\nShield closed: line up after the bolt"), "do not lead the player through a center bolt")
 g.toggle_pause()
 g.lane=g.boss_lane
 original_x = g.player.position.x
 g.player.position.x = g.boss.position.x - 1.4
 g.update_hud()
 assert(g.message.text=="BOLT IN CENTER - STAY CLEAR" and g.progress_label.text=="SHIELD CLOSED · FINISH LINING UP")
 g.player.position.x = original_x
 g.lane=1;g.update_hud();assert(g.message.text=="BOLT IN CENTER - LEFT/RIGHT OR JUMP")
 assert(g.progress_label.text=="SHIELD CLOSED · JUMP/SPACE NEAR BOLT")
 var release_at_pause: float = g.boss_clock
 g.toggle_pause()
 assert(g.message.text.ends_with("Bolt in center. As it nears:\nLEFT/RIGHT (← →) or JUMP/Space."))
 g.toggle_pause()
 g.options.buttons=false;g.toggle_pause()
 assert(g.message.text.ends_with("Bolt in center. As it nears:\nSide swipe/← → or swipe up/Space."))
 g._process(0.5)
 assert(g.boss_clock == release_at_pause and g.guardian_aim_event == "released")
 g.toggle_pause()
 g.options.buttons=true
 g.lane=2
 for t in range(54):g._process(1.0/60)
 assert(g.last_open and g.hearts==3 and g.guardian_bolt_approaching())
 assert(g.approaching_guardian_bolt_lane()==1 and g.message.text=="BOLT IN CENTER - STAY CLEAR")
 g.fire_time=0;g.input_action(3)
 var miss = g.entities.back()
 assert(miss.get_meta("kind")=="shot")
 # Put the shot at its endpoint without letting the live bolt pass first.
 miss.position.z=-17.9
 g._process(1.0/60)
 assert(g.guardian_feedback=="Missed - wait for bolt" and g.boss_hits==0)
 assert(g.boss_lane==0 and g.progress_label.text=="SHIELD OPEN · LINE UP AFTER BOLT")
 g.boss_hp=1;g.update_hud();assert(g.progress_label.text=="SHIELD OPEN · LINE UP AFTER BOLT")
 g.toggle_pause()
 assert(g.message.text.ends_with("Bolt in center: line up after it passes"))
 g.toggle_pause()
 g.boss_hp=3
 g.lane=1;g.update_hud()
 assert(g.message.text=="BOLT IN CENTER - LEFT/RIGHT OR JUMP" and g.progress_label.text=="SHIELD OPEN · JUMP/SPACE NEAR BOLT")
 g.options.buttons=false;g.update_hud()
 assert(g.progress_label.text=="SHIELD OPEN · SWIPE UP/SPACE NEAR BOLT")
 g.options.buttons=true;g.update_hud()
 g.lane=g.boss_lane;g.player.position.x=g.boss.position.x;g.update_hud()
 assert(g.message.text=="BOLT IN CENTER - STAY CLEAR" and g.progress_label.text=="SHIELD OPEN · TAP FIRE NOW")
 assert(g.fire_button.modulate.r < 1.0, "a bolt in another lane does not suppress the mint cue")
 g.toggle_pause()
 assert(g.message.text.ends_with("Bolt in center: stay clear\nShield open: tap FIRE or press F"))
 g.toggle_pause()
 g.options.buttons=false
 g.boss_hp=1
 g.toggle_pause()
 assert(g.message.text.ends_with("Bolt in center: stay clear\nFinal hit: tap FIRE or press F"))
 g.toggle_pause()
 g.options.buttons=true
 g.boss_hp=3
 g.lane=2
 g.guardian_feedback="HIT! Guardian 2 / 3";g.guardian_feedback_time=.9;g.boss_hits=2;g.boss_hp=1;g.update_hud()
 assert(g.status_label.text==g.guardian_feedback)
 assert(g.progress_label.text=="WAIT FOR OPENING - 1 HIT LEFT")
 assert(g.message.text=="BOLT IN CENTER - STAY CLEAR")
 g.lane=1;g.update_hud();assert(g.message.text=="BOLT IN CENTER - LEFT/RIGHT OR JUMP")
 assert(g.progress_label.text=="WAIT FOR OPENING - 1 HIT LEFT")
 g.toggle_pause()
 assert(g.message.text.ends_with("Bolt in center. As it nears:\nLEFT/RIGHT (← →) or JUMP/Space.\n2 hits landed. Wait for next opening."))
 g.toggle_pause()
 g.lane=2
 g.toggle_pause()
 assert(g.message.text.ends_with("Bolt in center: stay clear\n2 hits landed. Wait for next opening."))
 g.toggle_pause()
 g.paused=true;g.message.text="PAUSED";g.update_hud();assert(g.message.text=="PAUSED")
 g.paused=false
 for t in range(40):g._process(1.0/60)
 assert(g.last_open and not g.guardian_bolt_approaching() and g.message.text=="")
 g.start_level();assert(not g.guardian_bolt_approaching())
 g.mode="mission";g.mission_phase=2;g.last_open=true;g.boss_clock=2.5;g.boss_lane=0;g.lane=1;g.message.text="MISSION UNCHANGED";g.update_hud()
 assert(g.message.text=="MISSION UNCHANGED")
 g.boss_hits=2;g.boss_hp=2;g.update_hud()
 assert(g.progress_label.text=="WAIT FOR OPENING - 2 HITS LEFT")
 g.boss_hp=1;g.update_hud()
 assert(g.progress_label.text=="WAIT FOR OPENING - 1 HIT LEFT")
 g.boss_hits=0;g.update_hud()
 assert(g.progress_label.text=="FINAL HIT · MOVE LEFT, TAP FIRE")
 g.lane=0;g.player.position.x=g.boss.position.x;g.update_hud()
 assert(g.progress_label.text=="FINAL HIT · TAP FIRE NOW")
 g.mode="story";g.level=5
 for edge in [0,2]:
  g.start_level();g.lane=edge;g._process(1.0/60)
  assert(g.guardian_aim_event=="warning" and g.guardian_aim.target_lane==edge)
  assert(g.message.text==("BOLT AIM: LEFT - RIGHT OR JUMP" if edge==0 else "BOLT AIM: RIGHT - LEFT OR JUMP"))
  assert(g.progress_label.text=="SHIELD CLOSED · JUMP/SPACE NEAR BOLT")
  g.toggle_pause()
  assert(g.message.text.ends_with("RIGHT/→ or JUMP/Space." if edge==0 else "LEFT/← or JUMP/Space."))
  g.toggle_pause()
  g.options.buttons=false;g.toggle_pause()
  assert(g.message.text.ends_with("Swipe right/→ or swipe up/Space." if edge==0 else "Swipe left/← or swipe up/Space."))
  g.toggle_pause();g.options.buttons=true
  g.lane=1;g.update_hud()
  assert(g.progress_label.text==("BOLT AIM: LEFT - STAY CLEAR" if edge==0 else "BOLT AIM: RIGHT - STAY CLEAR"))
  for t in range(90):g._process(1.0/60)
  assert(g.approaching_guardian_bolt_lane()==edge)
  assert(g.message.text==("BOLT IN LEFT - STAY CLEAR" if edge==0 else "BOLT IN RIGHT - STAY CLEAR"))
  g.boss_lane=edge;g.update_hud()
  assert(g.progress_label.text=="SHIELD CLOSED - WAIT", "a live bolt blocks lining up in its lane")
  var bolt_name := "left" if edge == 0 else "right"
  var safe_name := "right" if edge == 0 else "left"
  g.toggle_pause()
  assert(g.message.text.ends_with("Bolt in %s: stay clear\nShield closed: line up after the bolt" % bolt_name), "no instruction to enter the bolt lane")
  g.toggle_pause()
  g.boss_lane=2-edge;g.update_hud()
  assert(g.progress_label.text==("SHIELD CLOSED - LINE UP RIGHT" if edge==0 else "SHIELD CLOSED - LINE UP LEFT"))
  g.toggle_pause()
  assert(g.message.text.ends_with("Bolt in %s: stay clear\nShield closed: line up in the %s lane" % [bolt_name, safe_name]))
  g.toggle_pause()
  g.lane=g.boss_lane
  original_x = g.player.position.x
  g.player.position.x = g.boss.position.x
  g.toggle_pause()
  assert(g.message.text.ends_with("Bolt in %s: stay clear\nShield closed: you're lined up" % bolt_name))
  g.toggle_pause()
  g.player.position.x = original_x
  g.lane=edge;g.update_hud()
  assert(g.message.text==("BOLT IN LEFT - RIGHT OR JUMP" if edge==0 else "BOLT IN RIGHT - LEFT OR JUMP"))
  assert(g.progress_label.text=="SHIELD CLOSED · JUMP/SPACE NEAR BOLT")
 g.start_level();g.spawn_time=999.0
 g.input_action(-1)
 for t in range(39):g._process(1.0/60)
 assert(g.guardian_aim.target_lane==0)
 g.input_action(1)
 for t in range(106):g._process(1.0/60)
 assert(g.last_open and g.boss_hits==0 and g.boss_lane==0 and g.approaching_guardian_bolt_lane()==0 and g.lane==1)
 assert(g.message.text=="BOLT IN LEFT - STAY CLEAR" and g.progress_label.text=="SHIELD OPEN · LINE UP AFTER BOLT")
 g.toggle_pause()
 assert(g.message.text.ends_with("Bolt in left: line up after it passes"))
 g.toggle_pause()
 g.lane=0;g.update_hud()
 assert(g.message.text=="BOLT IN LEFT - RIGHT OR JUMP" and g.progress_label.text=="SHIELD OPEN - LET BOLT PASS")
 assert(g.fire_button.modulate == Color.WHITE and not g.fire_button.disabled, "a bolt in the firing lane makes the cue neutral without disabling FIRE")
 g.lane=1;g.update_hud()
 assert(g.message.text=="BOLT IN LEFT - STAY CLEAR" and g.progress_label.text=="SHIELD OPEN · LINE UP AFTER BOLT")
 for t in range(40):g._process(1.0/60)
 assert(g.last_open and not g.guardian_bolt_approaching() and g.hearts==3)
 assert(g.message.text=="" and g.progress_label.text=="SHIELD OPEN · MOVE LEFT, TAP FIRE")
 assert(g.fire_button.modulate == Color.WHITE and not g.fire_button.disabled, "off-lane Story FIRE stays available without the mint cue")
 g.boss_lane=2;g.update_hud()
 assert(g.progress_label.text=="SHIELD OPEN · MOVE RIGHT, TAP FIRE")
 g.lane=2;g.boss_lane=1;g.update_hud()
 assert(g.progress_label.text=="SHIELD OPEN · MOVE TO CENTER, TAP FIRE")
 g.lane=1;g.boss_lane=0
 g.toggle_pause()
 assert(g.message.text.ends_with("Shield open: move left.\nThen tap FIRE or press F."))
 g.toggle_pause()
 g.boss_hp = 1
 g.options.buttons = false
 g.toggle_pause()
 assert(g.message.text.ends_with("Final hit: move left.\nThen tap FIRE or press F."))
 g.toggle_pause()
 g.boss_hp = 3
 g.options.buttons = true
 g.toggle_pause()
 g.toggle_pause()
 g.input_action(-1)
 g.toggle_pause()
 assert(g.message.text.ends_with("Shield open: finish lining up, then fire."))
 g.toggle_pause();g.update_hud()
 assert(g.progress_label.text=="SHIELD OPEN · FINISH LINING UP")
 assert(g.fire_button.modulate == Color.WHITE and not g.fire_button.disabled)
 g.boss_hp=1;g.update_hud()
 assert(g.progress_label.text=="FINAL HIT · FINISH LINING UP")
 g.boss_hp=3
 for t in range(12):g._process(1.0/60)
 assert(g.progress_label.text=="SHIELD OPEN · TAP FIRE NOW")
 assert(g.fire_button.modulate.r < 1.0, "lined-up Story FIRE has the mint cue")
 g.eclipse_ring_event = "incoming"
 g.update_hud()
 assert(g.progress_label.text == "JUMP/SPACE AT THE SHADOW BAR")
 assert(g.fire_button.modulate == Color.WHITE and not g.fire_button.disabled, "the ring jump has priority without blocking FIRE")
 g.eclipse_ring_event = "none"
 g.update_hud()
 assert(g.fire_button.modulate.r < 1.0 and g.progress_label.text == "SHIELD OPEN · TAP FIRE NOW", "the fire cue returns after the ring clears")
 g.boss_hp=1;g.update_hud()
 assert(g.progress_label.text=="FINAL HIT · TAP FIRE NOW")
 for goal in range(3):
  g.boss_lane=goal;g.lane=(goal+1)%3;g.update_hud()
  assert(g.progress_label.text=="FINAL HIT · MOVE %s, TAP FIRE" % ["LEFT", "TO CENTER", "RIGHT"][goal])
 g.lane=0;g.boss_lane=0
 g.boss_hits=2
 g.toggle_pause()
 assert("2 hits landed. Next opening in " in g.message.text and g.message.text.ends_with("s."))
 g.toggle_pause()
 g.start_level();g.spawn_time=999.0
 for t in range(210):
  g._process(1.0/60)
  if g.hearts < 3: break
 assert(g.running and g.hearts==2 and g.last_hit_kind=="bolt")
 assert(g.status_label.text=="BOLT HIT: -1 HEART (2 LEFT)")
 g.start_level();g.spawn_time=999.0;g.shield=true
 for t in range(210):
  g._process(1.0/60)
  if not g.shield: break
 assert(g.running and g.hearts==3 and not g.shield and g.last_hit_kind=="bolt")
 assert(g.status_label.text=="BOLT BLOCKED - SHIELD USED")
 var previous_buttons: bool = g.options.buttons
 for buttons_enabled in [false, true]:
  g.options.buttons=buttons_enabled
  g.start_level();g.spawn_time=999.0;g.hearts=1
  for t in range(210):
   g._process(1.0/60)
   if not g.running: break
  assert(not g.running and g.hearts==0 and g.last_hit_kind=="bolt")
  assert(g.action.text=="RETRY CHECKPOINT" and g.pieces.size()==5)
  for t in range(30):g._process(1.0/60)
  var hint := "Bolt: LEFT/RIGHT at lock-on.\nOr JUMP/Space as it nears." if buttons_enabled else "Bolt lock-on: swipe sideways/← →.\nOr swipe up/Space as it nears."
  var fight_lights := "Guardian %d %s left." % [g.boss_hp, "light" if g.boss_hp == 1 else "lights"]
  assert(g.message.text.ends_with(fight_lights + "\n" + hint))
 g.options.buttons=previous_buttons
 g.start_level();g.spawn_time=999.0
 var jumped := false
 for t in range(210):
  for item in g.entities:
   if not jumped and item.get_meta("guardian_aim", false) and item.position.z > -4.5:
    g.input_action(0);jumped=true
  g._process(1.0/60)
  if g.jump_bonus > 0: break
 assert(jumped and g.running and g.hearts==3 and g.jump_bonus==20)
 assert(g.status_label.text=="+20 BOLT CLEAR")
 var cleared_bolt: Node3D
 for item in g.entities:
  if item.get_meta("guardian_aim",false): cleared_bolt=item;break
 assert(cleared_bolt!=null and cleared_bolt.has_meta("action_cue"))
 var cleared_cue: Label3D=cleared_bolt.get_meta("action_cue")
 assert(not cleared_cue.visible)
 g.refresh_hazard_cues()
 assert(not cleared_cue.visible)
 g.mode="mission";g.start_level();g.spawn_time=999.0
 g.mission_cores=6;g._process(1.0/60)
 for t in range(1081):g._process(1.0/60)
 assert(g.mission_phase==2)
 for t in range(25):g._process(1.0/60)
 assert(not g.last_open and g.boss_lane==0 and g.lane==1)
 assert(g.progress_label.text=="SHIELD CLOSED - LINE UP LEFT")
 g.toggle_pause()
 var frozen_clock: float = g.boss_clock
 var opening_eta := ceili((g.GUARDIAN_SHIELD_OPEN_AT - frozen_clock) * 10.0) / 10.0
 var opening_note := "Shield opens in %.1fs." % opening_eta
 assert(g.message.text.ends_with("Shield closed: line up in the left lane\n" + opening_note))
 g._process(0.5)
 assert(g.boss_clock == frozen_clock and g.message.text.ends_with(opening_note))
 g.toggle_pause();g.input_action(-1);g.update_hud()
 assert(g.progress_label.text=="SHIELD CLOSED · FINISH LINING UP" and not g.guardian_shot_lined_up())
 g.toggle_pause()
 assert(g.message.text.ends_with("Shield closed: finish lining up\n" + opening_note))
 g.toggle_pause()
 for t in range(20): g._process(1.0/60)
 assert(not g.last_open and g.guardian_shot_lined_up() and g.progress_label.text=="LINED UP · WAIT TO FIRE")
 g.toggle_pause()
 assert("Shield closed: you're lined up" in g.message.text)
 g.toggle_pause()
 for t in range(110):g._process(1.0/60)
 assert(g.last_open and g.lane==g.boss_lane)
 assert(g.progress_label.text=="SHIELD OPEN · TAP FIRE NOW")
 assert(g.fire_button.modulate.r < g.fire_button.modulate.g, "lined-up FIRE has a mint cue")
 g.input_action(1);g.update_hud()
 assert(g.progress_label.text=="SHIELD OPEN · MOVE LEFT, TAP FIRE")
 assert(g.fire_button.modulate == Color.WHITE, "off-lane FIRE stays neutral without disabling it")
 g.input_action(-1)
 g.toggle_pause()
 assert(g.message.text.ends_with("Shield open: lined up. Tap FIRE or press F."))
 g.stop_audio();g.queue_free();await process_frame
 print("GUARDIAN_INFLIGHT_HUD_TEST_PASS: overlappingflight/open/fire/feedback/cap/pause/clear/reset/Mission")
 quit()
