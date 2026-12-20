extends SceneTree
# Natural-flow exposure: unforced fight clocks, real entity pipeline.
# The zero-death speedrun in test_campaign.gd ends the Story fight inside
# window 1 by design, so it never meets a ring. This suite plays patiently:
# one shot per chosen open window extends both fights across ring windows,
# dodging ordinary hazards and jumping bolts and rings as they come.
# Story crosses ring windows 2 and 5; Mission crosses 2 and 5 while its
# ordinary waves keep spawning in non-ring windows.
func fight_step(g, fire_windows):
 var jump=false
 var slide=false
 var dodge=-1
 for item in g.entities:
  var k=item.get_meta("kind")
  if k in ["orb","shield","shot"]: continue
  if item.position.z <= -9 or item.position.z >= 1: continue
  var il=int(item.get_meta("lane"))
  if (k=="ring" or item.get_meta("guardian_aim",false)) and g.height==0 and item.position.z > -8:
   jump=true
  elif il==g.lane:
   if k=="low" and g.height==0: jump=true
   elif k=="beam": slide=true
   elif k=="tall": dodge=(il+1)%3
 if jump: g.input_action(0)
 elif slide: g.input_action(2)
 if dodge>=0 and dodge!=g.lane: g.input_action(signi(dodge-g.lane))
 var desired=g.boss_lane
 if g.lane != desired and dodge<0: g.input_action(signi(desired-g.lane))
 elif g.lane==desired and g.last_open and g.boss_hits==0 and int(g.boss_clock/4.8) in fire_windows and g.fire_time==0 and absf(g.boss.position.x-g.player.position.x)<0.5:
  g.input_action(3)
func field_step(g):
 var target=g.lane
 var nz=-100.0
 for item in g.entities:
  if item.get_meta("kind")=="orb" and item.position.z < -1 and item.position.z > nz:
   target=roundi(item.position.x/2.2)+1
   nz=item.position.z
 for item in g.entities:
  if item.get_meta("kind") not in ["orb","shield","shot"] and item.position.z > -9 and item.position.z < 1:
   var il=int(item.get_meta("lane"))
   if il==target: target=(il+1)%3
   if il==g.lane:
    if item.get_meta("kind")=="low": g.input_action(0)
    elif item.get_meta("kind")=="beam": g.input_action(2)
 if target >= 0 and target != g.lane: g.input_action(signi(target-g.lane))
func _init():call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g);await process_frame
 g.set_process(false);g.mode="story";g.level=5;g.pieces=g.PIECES.duplicate();g.start_level();g.options.sound=false;g.stop_audio()
 # Story fight, patient fire windows 0/3/5: the win lands late in window 5.
 var telegraph_seen=false
 var max_window=0
 var ring_clears=0
 var steps=0
 while g.running and steps < 4000:
  steps+=1
  if g.eclipse_ring_event=="telegraph": telegraph_seen=true
  max_window=maxi(max_window,int(g.boss_clock/4.8))
  fight_step(g,[0,3,5])
  g._process(1.0/60)
  if g.pickup_feedback=="+20 RING CLEAR" and g.pickup_feedback_time>0.85: ring_clears+=1
 assert(g.action.text=="NEW JOURNEY" and not g.running)
 assert(telegraph_seen and max_window>=5)
 assert(g.hearts==3 and ring_clears>=2)
 # Mission from phase 0, seed 424242: field bot through cores and frost,
 # patient fight across ring windows 2 and 5, ordinary waves in between.
 g.mode="mission";g.start_level();g.options.sound=false;g.stop_audio()
 g.rng.seed=424242
 telegraph_seen=false
 max_window=0
 ring_clears=0
 steps=0
 while g.running and steps < 9000:
  steps+=1
  if g.mission_phase==2:
   if g.eclipse_ring_event=="telegraph": telegraph_seen=true
   max_window=maxi(max_window,int(g.boss_clock/4.8))
   fight_step(g,[0,3,4,6])
  else:
   field_step(g)
  g._process(1.0/60)
  if g.pickup_feedback=="+20 RING CLEAR" and g.pickup_feedback_time>0.85: ring_clears+=1
 assert(not g.running and g.action.text=="REPLAY MISSION" and g.boss_hp<=0)
 assert(telegraph_seen and max_window>=5)
 assert(g.hearts>0 and ring_clears>=2)
 g.stop_audio();g.queue_free();await process_frame
 print("RING_EXPOSURE_TEST_PASS story hearts=3, mission seed=424242 hearts>0: both fights cross ring windows 2 and 5 on natural clocks, rings jumped for RING CLEAR, runs completed")
 quit()
