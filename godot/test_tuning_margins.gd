extends SceneTree
# Week 3 tuning pass: the Guardian mechanics' readability margins are held
# here as measured invariants on the live scene, not assumed from constants.
# Story level 5 and Mission phase 2 run on the patient natural-flow bot while
# every ring crossing height and the star-storm catch window are recorded.
func fight_step(g, fire_windows):
 var jump=false
 var slide=false
 var dodge=-1
 for item in g.entities:
  var k=item.get_meta("kind")
  if k in ["orb","shield","shot","star"]: continue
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

func play_fight(g, fire_windows, ring_heights:Array):
 var steps=0
 while g.running and steps < 6000:
  steps+=1
  fight_step(g,fire_windows)
  # Rings are judged (and on a hit erased) inside _process, so read the
  # crossing height on the frame the ring is about to reach the line.
  for item in g.entities:
   if item.get_meta("kind")=="ring" and item.position.z < -1.1 and item.position.z + g.speed/60.0 >= -1.1:
    ring_heights.append(g.height)
  g._process(1.0/60)

func _init():call_deferred("run")
func run():
 # Constant-level invariants: telegraph and storm pacing stay generous.
 var rings=load("res://scripts/eclipse_rings.gd").new()
 assert(rings.TELEGRAPH_SECONDS>=1.0)
 assert(rings.FIRST_WINDOW>=2)
 var storm=load("res://scripts/star_storm.gd").new()
 assert(storm.DURATION>=4.0 and storm.SPAWN_EVERY<=0.5)
 # Physics-level invariants from the live scene: a jump holds the ring-clear
 # height band long enough, and a fight-speed ring gives real reaction time.
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g);await process_frame
 g.set_process(false);g.mode="story";g.level=5;g.pieces=g.PIECES.duplicate();g.start_level();g.options.sound=false;g.stop_audio()
 g.input_action(0)
 var air=-1.0
 var band=0.0
 for t in range(120):
  g._process(1.0/60)
  if air<0 and g.height>0: air=t/60.0
  if g.height>=0.65: band+=1.0/60
 assert(band>=0.4)
 var launch_to_arrival=16.9/g.speed
 assert(launch_to_arrival>=1.0)
 # Story fight on the patient bot: every ring crossed with height margin.
 var ring_heights=[]
 play_fight(g,[0,3,5],ring_heights)
 assert(g.action.text=="NEW JOURNEY")
 assert(ring_heights.size()>=2)
 var story_min=99.0
 for h in ring_heights:
  assert(h>=0.75)
  story_min=minf(story_min,h)
 g.stop_audio();g.queue_free();await process_frame
 # Mission phase 2 fight on the same bot at the faster mission speed.
 g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g);await process_frame
 # Mission from phase 0, seed 424242: the proven natural-flow path - field
 # bot through cores and frost, patient fight across ring windows 2 and 5.
 g.set_process(false);g.mode="mission";g.start_level();g.options.sound=false;g.stop_audio()
 g.rng.seed=424242
 assert(16.9/g.speed>=1.0)
 var mission_arrival=16.9/g.speed
 ring_heights=[]
 var msteps=0
 while g.running and msteps < 9000:
  msteps+=1
  if g.mission_phase==2:
   fight_step(g,[0,3,4,6])
   for item in g.entities:
    if item.get_meta("kind")=="ring" and item.position.z < -1.1 and item.position.z + g.speed/60.0 >= -1.1:
     ring_heights.append(g.height)
  else:
   field_step(g)
  g._process(1.0/60)
 print("MISSION_END running=",g.running," action=",g.action.text," hearts=",g.hearts," steps=",msteps," rings=",ring_heights)
 assert(not g.running and g.action.text=="REPLAY MISSION" and g.hearts>0)
 assert(ring_heights.size()>=2)
 var mission_min=99.0
 for h in ring_heights:
  assert(h>=0.75)
  mission_min=minf(mission_min,h)
 g.stop_audio();g.queue_free();await process_frame
 # Star-storm catch geometry: read-ahead and catch window on a live star.
 g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g);await process_frame
 g.set_process(false);g.mode="story";g.level=5;g.pieces=g.PIECES.duplicate();g.start_level();g.options.sound=false;g.stop_audio()
 g.boss_clock=2.5;g._process(0.01);g.lane=g.boss_lane;g.player.position.x=g.LANES[g.lane];g.boss.position.x=g.player.position.x
 for n in range(2):
  g.fire_time=0;g.input_action(3)
  for t in range(18):g._process(1.0/60)
 g.boss_clock=4.79;g._process(0.02);g.boss_clock=7.19;g._process(0.02)
 g.lane=g.boss_lane;g.player.position.x=g.LANES[g.lane];g.boss.position.x=g.player.position.x
 g.fire_time=0;g.input_action(3)
 for t in range(18):g._process(1.0/60)
 assert(g.finale)
 # Park the runner one lane away so the star is never actually caught; the
 # catchable window is then the full time the lane's own center qualifies.
 var star=null
 var born=-1.0
 var first_catchable=-1.0
 var window=0.0
 var clock=0.0
 for t in range(200):
  if star==null:
   for item in g.entities:
    if item.get_meta("kind")=="star": star=item
   if star != null: born=clock
  else:
   g.lane=(int(star.get_meta("lane"))+1)%3
   g.player.position.x=g.LANES[g.lane]
   if absf(star.position.z)<1.4 and star.position.y<2.0:
    window+=1.0/60
    if first_catchable<0: first_catchable=clock
  g._process(1.0/60)
  clock+=1.0/60
  if star != null and not is_instance_valid(star): break
  if star != null and not g.entities.has(star): break
 assert(star != null)
 assert(born>=0 and window>=0.15)
 # Read-ahead: the star becomes catchable well after it appears on track.
 assert(first_catchable>=0 and first_catchable-born>=1.5)
 print("TUNING_MARGINS_MEASURED band=%.2fs story_arrival=%.2fs mission_arrival=%.2fs story_ring_min_h=%.2f mission_ring_min_h=%.2f star_window=%.2fs star_read_ahead=%.2fs" % [band,launch_to_arrival,mission_arrival,story_min,mission_min,window,first_catchable-born])
 g.stop_audio();g.queue_free();await process_frame
 print("TUNING_MARGINS_TEST_PASS telegraph>=1.0s, jump band>=0.4s, ring arrival>=1.0s at fight speed, bot ring heights>=0.75 (story+mission), star window>=0.15s, read-ahead>=1.5s MEASURED")

 quit()
