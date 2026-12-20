extends SceneTree
# Week 3 difficulty pass, unit 2: the playthrough-data baseline.
# The natural-flow bot plays the full six-level Story campaign and the full
# Mission on fixed seeds while every level's clear time, hits taken, deaths
# and jump-clear points are recorded. The printed BASELINE_DATA lines are
# the measured reference for any future retune; the asserts hold the
# regression floor (completion, zero-death Story, per-level step ceilings
# with headroom). No number is tuned here - this suite establishes the data.
func _init():call_deferred("run")

func blank():
 return {"steps":0,"hits":0,"deaths":0,"jump_pts":0}

func play_story(g, data:Dictionary) -> int:
 var deaths=0
 var cur=0
 var level_start=0
 var last_hearts=3
 var last_jump=0
 var steps=0
 while steps < 30000:
  steps+=1
  if not g.running:
   if g.action.text=="NEW JOURNEY": break
   if g.pending_advance:
    g.on_action()
   else:
    deaths+=1
    data.get(cur,blank()).deaths+=1
    if deaths>5: break
    g.on_action()
    last_hearts=g.hearts
  elif not g.unlock or g.playable_sea_exit():
   if g.level==5:
    var desired=g.boss_lane
    for item in g.entities:
     if item.get_meta("kind")=="ring" and item.position.z > -8 and item.position.z < 1 and g.height==0:
      g.input_action(0)
    if desired!=g.lane: g.input_action(signi(desired-g.lane))
    elif g.last_open and g.boss_hits==0 and int(g.boss_clock/4.8) in [0,3,5] and g.fire_time==0 and absf(g.boss.position.x-g.player.position.x)<0.5:
     g.input_action(3)
   else:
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
    if target>=0 and target!=g.lane: g.input_action(signi(target-g.lane))
   g._process(1.0/60)
  else:
   g._process(1.0/60)
  if g.level!=cur:
   print("LEVEL_CHANGE at step ",steps," from ",cur," to ",g.level)
   data[cur].steps=steps-level_start
   cur=g.level
   level_start=steps
   last_hearts=g.hearts
   last_jump=g.jump_bonus
  if not data.has(cur): data[cur]=blank()
  if g.hearts<last_hearts:
   data[cur].hits+=last_hearts-g.hearts
   last_hearts=g.hearts
  data[cur].jump_pts+=g.jump_bonus-last_jump
  last_jump=g.jump_bonus
 # The reunion resets g.level to 0, so cur may already have recorded data;
 # only close a level that has none.
 if g.action.text=="NEW JOURNEY" and data[cur].steps==0:
  data[cur].steps=steps-level_start
 return deaths

func run():
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g);await process_frame
 g.set_process(false)
 g.rng.seed=104729
 g.mode="story";g.level=0;g.pieces=[];g.start_level();g.options.sound=false;g.stop_audio()
 var data={0:blank(),1:blank(),2:blank(),3:blank(),4:blank(),5:blank()}
 var deaths=play_story(g,data)
 print("BASELINE_DATA story deaths=",deaths," total_steps=",data[0].steps+data[1].steps+data[2].steps+data[3].steps+data[4].steps+data[5].steps)
 for l in range(6):
  print("BASELINE_DATA story L%d steps=%d hits=%d deaths=%d jump_pts=%d" % [l,data[l].steps,data[l].hits,data[l].deaths,data[l].jump_pts])
 assert(g.action.text=="NEW JOURNEY")
 assert(deaths==0)
 for l in range(5): assert(data[l].steps>0 and data[l].steps<=2600)
 assert(data[5].steps>0 and data[5].steps<=4200)
 g.stop_audio();g.queue_free();await process_frame
 # Mission baseline on the proven exposure path and seed.
 g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g);await process_frame
 g.set_process(false);g.mode="mission";g.start_level();g.options.sound=false;g.stop_audio()
 g.rng.seed=424242
 var mhits=0
 var mlast=g.hearts
 var msteps=0
 while g.running and msteps < 9000:
  msteps+=1
  if g.mission_phase==2:
   var desired=g.boss_lane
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
     if k=="low" and g.height==0 and item.position.z > -0.45*g.speed: jump=true
     elif k=="beam" and item.position.z > -0.45*g.speed: slide=true
     elif k=="tall": dodge=(il+1)%3
   if jump: g.input_action(0)
   elif slide: g.input_action(2)
   if dodge>=0 and dodge!=g.lane: g.input_action(signi(dodge-g.lane))
   if g.lane!=desired and dodge<0: g.input_action(signi(desired-g.lane))
   elif g.lane==desired and g.last_open and g.boss_hits==0 and int(g.boss_clock/4.8) in [0,3,4,6] and g.fire_time==0 and absf(g.boss.position.x-g.player.position.x)<0.5:
    g.input_action(3)
  else:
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
      if item.get_meta("kind")=="low" and item.position.z > -0.45*g.speed: g.input_action(0)
      elif item.get_meta("kind")=="beam" and item.position.z > -0.45*g.speed: g.input_action(2)
   if target>=0 and target!=g.lane: g.input_action(signi(target-g.lane))
  g._process(1.0/60)
  if g.hearts<mlast:
   mhits+=mlast-g.hearts
   mlast=g.hearts
 print("BASELINE_DATA mission steps=%d hits=%d hearts_left=%d end=%s" % [msteps,mhits,g.hearts,g.action.text])
 assert(not g.running and g.action.text=="REPLAY MISSION" and g.hearts>0)
 g.stop_audio();g.queue_free();await process_frame
 print("DIFFICULTY_DATA_TEST_PASS story zero-death completion + per-level data, mission completion + data MEASURED")
 quit()
