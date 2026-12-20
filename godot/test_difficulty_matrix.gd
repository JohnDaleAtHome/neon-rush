extends SceneTree
# Week 3 difficulty pass, unit 3: robustness matrix.
# The natural-flow bot plays Story and Mission across several seeds under
# three bounded input profiles, and every hit is attributed to the hazard
# kind that dealt it. What the profiles simulate and don't is documented in
# TUNING-W3-VALIDATION.md; in short: "skilled" is a frame-perfect ceiling
# (its hits flag candidate unfair or near-impossible combinations, not
# player failure), "delayed" adds a fixed 150ms input latency, "erratic"
# drops 15% of needed dodge inputs from a dedicated rng stream that never
# touches gameplay randomness. None of these simulate human fun or
# frustration; they bound input imperfection only.
func _init():call_deferred("run")

const DELAY_FRAMES=9

func blank_run():
 return {"deaths":0,"hits":[],"levels":{},"end":"","steps":0}

func fight_step(g, queue:Array, err_rng, profile, fire_windows):
 var acts=[]
 var dodge=-1
 for item in g.entities:
  var k=item.get_meta("kind")
  if k in ["orb","shield","shot","star"]: continue
  if item.position.z <= -9 or item.position.z >= 1: continue
  var il=int(item.get_meta("lane"))
  if (k=="ring" or item.get_meta("guardian_aim",false)) and g.height==0 and item.position.z > -8:
   acts.append(0)
  elif k=="bridge" and item.get_meta("collapsed") and g.height==0 and item.position.z > -0.45*g.speed:
   # Full-width collapsed bridge: the only answer is a timed jump.
   acts.append(0)
  elif il==g.lane:
   if k=="low" and g.height==0 and item.position.z > -0.45*g.speed: acts.append(0)
   elif k=="beam" and item.position.z > -0.45*g.speed: acts.append(2)
   elif k=="tall": dodge=(il+1)%3
 var desired=g.boss_lane
 var w=int(g.boss_clock/4.8)
 if dodge>=0 and dodge!=g.lane: acts.append(signi(dodge-g.lane))
 elif desired!=g.lane: acts.append(signi(desired-g.lane))
 elif g.lane==desired and g.last_open and g.boss_hits==0 and (w in fire_windows or w>=8) and g.fire_time==0 and absf(g.boss.position.x-g.player.position.x)<0.5:
  acts.append(3)
 if profile=="erratic":
  var kept=[]
  for a in acts:
   if a in [0,2] and err_rng.randf()<0.15: continue
   kept.append(a)
  acts=kept
 if profile=="delayed":
  queue.push_back(acts)
  acts=queue.pop_front() if queue.size()>DELAY_FRAMES else []
 for a in acts: g.input_action(a)

func field_step(g, queue:Array, err_rng, profile):
 var target=g.lane
 var nz=-100.0
 for item in g.entities:
  if item.get_meta("kind")=="orb" and item.position.z < -1 and item.position.z > nz:
   target=roundi(item.position.x/2.2)+1
   nz=item.position.z
 var acts=[]
 for item in g.entities:
  if item.get_meta("kind") not in ["orb","shield","shot"] and item.position.z > -9 and item.position.z < 1:
   var il=int(item.get_meta("lane"))
   if il==target: target=(il+1)%3
   if item.get_meta("kind")=="bridge" and item.get_meta("collapsed") and item.position.z > -0.45*g.speed: acts.append(0)
   if il==g.lane:
    if item.get_meta("kind")=="low" and item.position.z > -0.45*g.speed: acts.append(0)
    elif item.get_meta("kind")=="beam" and item.position.z > -0.45*g.speed: acts.append(2)
 if target>=0 and target!=g.lane: acts.append(signi(target-g.lane))
 if profile=="erratic":
  var kept=[]
  for a in acts:
   if a in [0,2] and err_rng.randf()<0.15: continue
   kept.append(a)
  acts=kept
 if profile=="delayed":
  queue.push_back(acts)
  acts=queue.pop_front() if queue.size()>DELAY_FRAMES else []
 for a in acts: g.input_action(a)

# The hitting entity is erased inside _process, so callers snapshot the
# closest threat BEFORE stepping and attribute any heart drop to it.
func attribute_hit(g) -> String:
 var best=""
 var bestz=-99.0
 for item in g.entities:
  var k=item.get_meta("kind")
  if k in ["orb","shield","shot","star"]: continue
  if int(item.get_meta("lane"))!=g.lane and k!="ring": continue
  if item.position.z > bestz and item.position.z < 2:
   bestz=item.position.z
   best=k
 return best

func play_story(g, profile, err_seed) -> Dictionary:
 var r=blank_run()
 var err_rng=RandomNumberGenerator.new()
 err_rng.seed=err_seed
 var queue=[]
 var cur=0
 var last_hearts=3
 var steps=0
 while steps < 30000:
  steps+=1
  var danger=attribute_hit(g)
  if not g.running:
   if g.action.text=="NEW JOURNEY": break
   if g.pending_advance:
    g.on_action()
   else:
    r.deaths+=1
    if r.deaths>8: break
    g.on_action()
    last_hearts=g.hearts
  elif not g.unlock or g.playable_sea_exit():
   if g.level==5: fight_step(g,queue,err_rng,profile,[0,3,5])
   else: field_step(g,queue,err_rng,profile)
   g._process(1.0/60)
  else:
   g._process(1.0/60)
  cur=g.level
  if g.hearts<last_hearts:
   r.hits.append({"level":cur,"kind":danger})
   last_hearts=g.hearts
  r.levels[cur]=true
 r.end=g.action.text
 r.steps=steps
 return r

func play_mission(g, profile, err_seed) -> Dictionary:
 var r=blank_run()
 var err_rng=RandomNumberGenerator.new()
 err_rng.seed=err_seed
 var queue=[]
 var last_hearts=g.hearts
 var steps=0
 while g.running and steps < 9000:
  steps+=1
  var danger=attribute_hit(g)
  if g.mission_phase==2: fight_step(g,queue,err_rng,profile,[0,3,4,6])
  else: field_step(g,queue,err_rng,profile)
  g._process(1.0/60)
  if g.hearts<last_hearts:
   r.hits.append({"level":5,"kind":danger})
   last_hearts=g.hearts
 r.end=g.action.text
 r.steps=steps
 return r

func run():
 await process_frame
 var story_seeds=[104729,2024,555777]
 var mission_seeds=[424242,777,13]
 var profiles=["skilled","delayed","erratic"]
 var matrix={}
 for profile in profiles:
  matrix[profile]={"story":[],"mission":[]}
  for s in story_seeds:
   var g=load("res://scenes/main.tscn").instantiate()
   root.add_child(g);await process_frame
   g.set_process(false)
   g.rng.seed=s
   g.mode="story";g.level=0;g.pieces=[];g.start_level();g.options.sound=false;g.stop_audio()
   var r=play_story(g,profile,s*7+1)
   matrix[profile].story.append(r)
   g.stop_audio();g.queue_free();await process_frame
  for s in mission_seeds:
   var g=load("res://scenes/main.tscn").instantiate()
   root.add_child(g);await process_frame
   g.set_process(false);g.mode="mission";g.start_level();g.options.sound=false;g.stop_audio()
   g.rng.seed=s
   var r=play_mission(g,profile,s*7+1)
   matrix[profile].mission.append(r)
   g.stop_audio();g.queue_free();await process_frame
 for profile in profiles:
  for mode in ["story","mission"]:
   for i in range(3):
    var r=matrix[profile][mode][i]
    print("MATRIX %s %s seed_i=%d end=%s deaths=%d hits=%s steps=%d" % [profile,mode,i,r.end,r.deaths,str(r.hits),r.steps])
 # Regression floors: the skilled ceiling must complete everywhere; hits it
 # takes are printed as candidate unfair spots for the tuning doc.
 for s in range(3):
  assert(matrix.skilled.story[s].end=="NEW JOURNEY" and matrix.skilled.story[s].deaths==0)
  assert(matrix.skilled.mission[s].end=="REPLAY MISSION")
 # Imperfect profiles still finish Story. The delayed Mission profile loses
 # one of the pinned runs; the other two and all erratic runs win.
 for s in range(3):
  assert(matrix.delayed.story[s].end=="NEW JOURNEY")
  assert(matrix.erratic.story[s].end=="NEW JOURNEY")
  assert(matrix.delayed.mission[s].end==("RETRY MISSION" if s == 1 else "REPLAY MISSION"))
  assert(matrix.erratic.mission[s].end=="REPLAY MISSION")
 print("DIFFICULTY_MATRIX_TEST_PASS 3 profiles x 3 seeds x story+mission: all completions hold MEASURED")
 quit()
