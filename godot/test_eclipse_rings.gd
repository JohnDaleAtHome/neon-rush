extends SceneTree
# Eclipse rings: telegraph/launch cadence, pause freeze, all-lane hit window,
# jump clear scoring, open-shield cancel, re-arm on retry, Mission wiring.
func sweep(g):
 for item in g.entities.duplicate():
  if item.get_meta("kind") not in ["ring","orb"]:
   g.entities.erase(item);item.queue_free()
func fresh(g):
 g.start_level();g.options.sound=false;g.stop_audio()
 g.boss_clock=9.62;g._process(0.02)
func _init():call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g);await process_frame
 g.set_process(false);g.mode="story";g.level=5;g.pieces=g.PIECES.duplicate();g.start_level();g.options.sound=false;g.stop_audio()
 # The first two shield windows teach aim and dodge: no ring activity.
 for t in range(120):
  g._process(1.0/60);sweep(g)
 assert(g.eclipse_ring_event=="none")
 # Third closed window: telegraph, then launch after 1.2s.
 g.options.buttons=true
 fresh(g)
 for t in range(6):
  g._process(1.0/60);sweep(g)
 assert(g.eclipse_ring_event=="telegraph" and g.eclipse_rings.telegraphing)
 assert(g.message.text=="NO SAFE LANE")
 assert(g.progress_label.text=="STAY GROUNDED · THEN JUMP/SPACE")
 g.options.buttons=false;g.update_hud()
 assert(g.progress_label.text=="STAY GROUNDED · THEN SWIPE UP/SPACE")
 var opening_charge: String = g.status_label.text.get_slice(" · ", 1)
 g.toggle_pause()
 assert(g.message.text.ends_with("Ring launches in %s · all lanes.\nAt the shadow bar: swipe up or Space." % opening_charge))
 g.toggle_pause()
 g.options.buttons=true;g.update_hud()
 var first_charge: String = g.status_label.text
 assert(first_charge.begins_with("ECLIPSE RING CHARGING · 1."), first_charge)
 # The charging silhouette stands at the spawn point, dim and off the entity list.
 assert(g.ring_ghost!=null and is_instance_valid(g.ring_ghost))
 assert(g.ring_ghost.has_node("GhostBar") and g.ring_ghost.has_node("GhostTorus"))
 assert(g.ring_ghost.get_node("GhostBar").material_override.emission==Color("3d2a6e"))
 assert(g.ring_ghost.get_node("GhostTorus").material_override.emission==Color("8a3fd6"))
 assert(g.ring_ghost.get_node("GhostTorus").material_override.emission_energy_multiplier<0.5)
 var ghost_in_entities=false
 for item in g.entities:
  if item==g.ring_ghost:ghost_in_entities=true
 assert(not ghost_in_entities)
 # Full motion: the silhouette brightens as the charge completes.
 var ghost_e1=g.ring_ghost.get_node("GhostTorus").material_override.emission_energy_multiplier
 for t in range(30):g._process(1.0/60);sweep(g)
 assert(g.eclipse_ring_event=="telegraph" and g.ring_ghost!=null)
 var ghost_e2=g.ring_ghost.get_node("GhostTorus").material_override.emission_energy_multiplier
 assert(ghost_e2>ghost_e1)
 assert(g.status_label.text.begins_with("ECLIPSE RING CHARGING · 0.") and g.status_label.text != first_charge, g.status_label.text)
 # Pause freezes the telegraph.
 var age=g.eclipse_rings.telegraph_age
 var later_charge: String = g.status_label.text.get_slice(" · ", 1)
 g.toggle_pause()
 assert(g.message.text.ends_with("Ring launches in %s · all lanes.\nAt the shadow bar: JUMP or Space." % later_charge))
 var frozen_summary: String = g.message.text
 for t in range(120):g._process(1.0/60)
 assert(g.message.text == frozen_summary, "pausing keeps the countdown and instruction frozen")
 g.toggle_pause()
 assert(g.eclipse_rings.telegraph_age==age and g.eclipse_rings.telegraphing)
 for t in range(80):
  g._process(1.0/60);sweep(g)
 assert(g.eclipse_ring_event=="incoming")
 assert(g.ring_ghost==null)
 assert(g.message.text=="ECLIPSE RING - ALL LANES")
 assert(not "RING CHARGING" in g.status_label.text, g.status_label.text)
 var ring_buttons: bool = g.options.buttons
 g.options.buttons = true
 g.update_hud()
 assert(g.progress_label.text == "JUMP/SPACE AT THE SHADOW BAR")
 g.options.buttons = false
 g.update_hud()
 assert(g.progress_label.text == "SWIPE UP/SPACE AT THE SHADOW BAR")
 g.options.buttons = ring_buttons
 g.update_hud()
 var ring=null
 for item in g.entities:
  if item.get_meta("eclipse_ring",false):ring=item
 assert(ring!=null and ring.get_meta("kind")=="ring" and ring.mesh==null)
 for buttons_enabled in [true, false]:
  g.options.buttons = buttons_enabled
  g.toggle_pause()
  var ring_pause_hint := "Ring: all lanes. JUMP/Space at the shadow bar." if buttons_enabled else "Ring: all lanes.\nSwipe up/Space at the shadow bar."
  assert(g.message.text.ends_with(ring_pause_hint))
  g.toggle_pause()
 g.options.buttons = ring_buttons
 g.toggle_pause()
 var paused_ring_position: Vector3 = ring.position
 g._process(0.5)
 assert(g.eclipse_ring_event == "incoming" and ring.position == paused_ring_position)
 g.toggle_pause()
 assert(ring.has_node("RingBar") and ring.has_node("RingTorus") and ring.has_node("RingMoon") and ring.has_node("RingMoonGlow") and ring.has_node("RingCap"))
 assert(ring.get_node("RingTorus").material_override.emission==Color("8a3fd6"))
 assert(ring.get_node("RingInlay").material_override.emission==Color("ffbd63"))
 assert(ring.get_node("RingCap").material_override.emission==Color("ffbd63"))
 assert(ring.has_meta("action_cue") and ring.get_meta("action_cue").text=="JUMP")
 # Jump through it: clear, scored, no damage. It spans every lane by judgment.
 var guard=0
 while ring.position.z < -4.5 and guard < 300:
  g._process(1.0/60);sweep(g);guard+=1
 assert(guard < 300)
 g.input_action(0)
 var saw_cleared_ring := false
 for t in range(60):
  g._process(1.0/60);sweep(g)
  if is_instance_valid(ring) and ring.get_meta("ring_judged", false):
   saw_cleared_ring = true
   assert(not ring.get_meta("action_cue").visible)
 assert(saw_cleared_ring)
 assert(g.hearts==3 and g.jump_bonus==20 and g.eclipse_ring_event=="none")
 # The colorblind-safe palette carries the bar's jump glow as well.
 g.options.cbsafe=true
 fresh(g)
 for t in range(86):
  g._process(1.0/60);sweep(g)
 assert(g.eclipse_ring_event=="incoming")
 var safe_ring=null
 for item in g.entities:
  if item.get_meta("eclipse_ring",false):safe_ring=item
 assert(safe_ring!=null and safe_ring.get_node("RingInlay").material_override.emission==Color("f0e442"))
 assert(safe_ring.get_node("RingCap").material_override.emission==Color("f0e442"))
 g.options.cbsafe=false
 # Standing still: the ring hits exactly once, whatever the lane.
 fresh(g)
 g.lane=2;g.player.position.x=g.LANES[2]
 for t in range(86):
  g._process(1.0/60);sweep(g)
 assert(g.eclipse_ring_event=="incoming")
 var saw_ring_hit := false
 for t in range(160):
  g._process(1.0/60);sweep(g)
  if g.status_label.text == "RING HIT: -1 HEART (2 LEFT)": saw_ring_hit = true
 assert(saw_ring_hit and g.hearts==2 and g.eclipse_ring_event=="none")
 var still=false
 for item in g.entities:
  if item.get_meta("eclipse_ring",false):still=true
 assert(not still)
 # A carried shield names what it blocked and keeps all three hearts.
 fresh(g)
 g.shield=true
 for t in range(300):
  g._process(1.0/60);sweep(g)
  if not g.shield: break
 assert(not g.shield and g.hearts==3 and g.last_hit_kind=="ring")
 assert(g.status_label.text=="RING BLOCKED - SHIELD USED")
 # A fatal Story ring hit gives checkpoint-specific advice without losing pieces.
 var previous_buttons: bool = g.options.buttons
 for buttons_enabled in [false, true]:
  g.options.buttons=buttons_enabled
  fresh(g)
  g.hearts=1;g.shield=false;g.guard=0.0
  for t in range(300):
   g._process(1.0/60);sweep(g)
   if not g.running: break
  assert(not g.running and g.last_hit_kind=="ring" and g.action.text=="RETRY CHECKPOINT")
  var gesture_hint := "JUMP/Space at the shadow bar." if buttons_enabled else "Swipe up/Space at the shadow bar."
  var fight_lights := "Guardian %d %s left." % [g.boss_hp, "light" if g.boss_hp == 1 else "lights"]
  assert(g.pieces.size()==5 and g.message.text.ends_with(fight_lights + "\nEclipse ring: all lanes.\n" + gesture_hint))
 g.options.buttons=previous_buttons
 # An opened shield cancels a pending telegraph: no surprise ring.
 fresh(g)
 g.options.motion_system=false;g.options.motion=true
 for t in range(6):
  g._process(1.0/60);sweep(g)
 assert(g.eclipse_ring_event=="telegraph")
 # Reduced motion: the silhouette holds its steady dim charge instead.
 var ghost_rm=g.ring_ghost.get_node("GhostTorus").material_override.emission_energy_multiplier
 for t in range(12):g._process(1.0/60);sweep(g)
 assert(g.ring_ghost!=null and abs(g.ring_ghost.get_node("GhostTorus").material_override.emission_energy_multiplier-ghost_rm)<0.001)
 g.options.motion_system=true
 g.boss_clock=12.1;g._process(0.02)
 assert(g.eclipse_ring_event=="none" and not g.eclipse_rings.telegraphing)
 assert(g.ring_ghost==null)
 var canceled=true
 for item in g.entities:
  if item.get_meta("eclipse_ring",false):canceled=false
 assert(canceled)
 # Re-arm proof: the fresh fights above telegraphed again after earlier launches.
 # Mission phase 2 runs the same ring phase.
 g.options.buttons=false
 g.mode="mission";g.start_level();g.options.sound=false;g.stop_audio()
 g.mission_cores=6;g._process(0.016)
 assert(g.mission_phase==1)
 g._process(18.1)
 assert(g.mission_phase==2 and g.boss!=null)
 assert(g.hud.text.begins_with("MISSION 3/3 · GUARDIAN\n"))
 g.boss_clock=9.62;g._process(0.02)
 for t in range(6):g._process(1.0/60)
 assert(g.eclipse_ring_event=="telegraph")
 assert(g.ring_ghost!=null and is_instance_valid(g.ring_ghost))
 g.update_hud()
 assert(g.message.text=="NO SAFE LANE" and g.progress_label.text=="STAY GROUNDED · THEN SWIPE UP/SPACE")
 g.options.buttons=true;g.update_hud()
 assert(g.message.text=="NO SAFE LANE" and g.progress_label.text=="STAY GROUNDED · THEN JUMP/SPACE")
 var mission_charge: String = g.status_label.text.get_slice(" · ", 1)
 for remaining_hearts in [g.hearts, 1]:
  var original_hearts: int = g.hearts
  g.hearts = remaining_hearts
  g.toggle_pause()
  var health := "Last heart" if remaining_hearts == 1 else "Hearts %d" % remaining_hearts
  assert(" · %s · %s · Time\u00a0" % [health, g.score_pts_text()] in g.message.text, g.message.text)
  assert(g.message.text.ends_with("Ring launches in %s · all lanes.\nAt the shadow bar: JUMP or Space." % mission_charge))
  g.toggle_pause()
  g.hearts = original_hearts
 g.options.buttons=false;g.update_hud()
 assert(g.status_label.text.begins_with("ECLIPSE RING CHARGING · "), g.status_label.text)
 # A ring that takes the last heart gets its own actionable Mission retry tip.
 g.hearts=1;g.shield=false;g.guard=0.0
 var saw_mission_launch := false
 for t in range(300):
  sweep(g);g._process(1.0/60)
  if not g.running: break
  if g.eclipse_ring_event == "incoming":
   saw_mission_launch = true
   assert(g.message.text == "ECLIPSE RING - ALL LANES" and g.progress_label.text == "SWIPE UP/SPACE AT SHADOW BAR", "the Mission ring names both controls without losing coverage or timing")
   g.options.buttons = true
   g.update_hud()
   assert(g.message.text == "ECLIPSE RING - ALL LANES" and g.progress_label.text == "JUMP/SPACE AT SHADOW BAR", "button mode names the touch and keyboard inputs")
   g.options.buttons = false
   g.update_hud()
 assert(saw_mission_launch)
 assert(not g.running and g.hearts==0 and g.last_hit_kind=="ring" and g.action.text=="RETRY MISSION")
 assert("Guardian: 4 hits left.\nAll lanes: swipe up/Space at the shadow bar." in g.message.text)
 assert(g.history[0].outcome.begins_with("An eclipse ring ended the mission."))
 g.stop_audio();g.queue_free();await process_frame
 print("ECLIPSE_RINGS_TEST_PASS cadence/telegraph/pause/launch/art/jumpclear/all-lane-hit/open-cancel/rearm/Mission SYNTHETIC")
 quit()
