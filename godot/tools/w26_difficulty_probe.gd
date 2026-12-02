extends SceneTree
# W26 difficulty-curve measurement (machine data only, no balance changes).
# Reuses the natural-flow bot profiles from test_difficulty_matrix.gd
# (skilled = frame-perfect ceiling, delayed = 150ms latency, erratic = drops
# 15% of needed dodges) plus "idle" (no input). Runs the story campaign on
# three seeds per profile and logs per-level hearts lost, death events with
# time-in-level and attributed hazard, and level completions.
# Run: Godot -s tools/w26_difficulty_probe.gd -- <out.json>
const DELAY_FRAMES=9

func fight_step(g, queue:Array, err_rng, profile, fire_windows):
 if profile=="idle": return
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
   acts.append(0)
  elif il==g.lane:
   if k=="low" and g.height==0 and item.position.z > -0.45*g.speed: acts.append(0)
   elif k=="beam" and item.position.z > -0.45*g.speed: acts.append(2)
   elif k=="tall": dodge=(il+1)%3
 var desired=g.boss_lane
 var w=int(g.boss_clock/4.8)
 if profile=="erratic":
  if dodge>=0 and dodge!=g.lane and err_rng.randf()<0.15: dodge=-1
  if not acts.is_empty() and err_rng.randf()<0.15: acts=[]
 if profile=="delayed":
  queue.append(acts)
  acts=queue.pop_front() if queue.size()>DELAY_FRAMES else []
 else:
  queue.clear()
 if dodge>=0 and dodge!=g.lane: acts.append(signi(dodge-g.lane))
 elif desired!=g.lane: acts.append(signi(desired-g.lane))
 elif g.lane==desired and g.last_open and g.boss_hits==0 and (w in fire_windows or w>=8) and g.fire_time==0 and absf(g.boss.position.x-g.player.position.x)<0.5:
  acts.append(3)
 for a in acts: g.input_action(a)

func field_step(g, queue:Array, err_rng, profile):
 if profile=="idle": return
 var target=g.lane
 var nz=-100.0
 for item in g.entities:
  if item.get_meta("kind")=="orb" and item.position.z < -1 and item.position.z > nz:
   target=roundi(item.position.x/2.2)+1
   nz=item.position.z
 var acts=[]
 for item in g.entities:
  var k=item.get_meta("kind")
  if k in ["orb","shield","shot","star"]: continue
  if item.position.z <= -9 or item.position.z >= 1: continue
  var il=int(item.get_meta("lane"))
  if (k=="ring" or item.get_meta("guardian_aim",false)) and g.height==0 and item.position.z > -8:
   acts.append(0)
  elif k=="bridge" and item.get_meta("collapsed") and g.height==0 and item.position.z > -0.45*g.speed:
   acts.append(0)
  elif il==g.lane:
   if k=="low" and g.height==0 and item.position.z > -0.45*g.speed: acts.append(0)
   elif k=="beam" and item.position.z > -0.45*g.speed: acts.append(2)
   elif k=="tall" and il==target: target=(il+1)%3
 if profile=="erratic":
  if target>=0 and target!=g.lane and err_rng.randf()<0.15: target=g.lane
  if not acts.is_empty() and err_rng.randf()<0.15: acts=[]
 if profile=="delayed":
  queue.append(acts)
  acts=queue.pop_front() if queue.size()>DELAY_FRAMES else []
 else:
  queue.clear()
 if target>=0 and target!=g.lane: acts.append(signi(target-g.lane))
 for a in acts: g.input_action(a)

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
 var r={"deaths":[],"hits":[],"levels":{},"end":"","steps":0,"wave_log":[]}
 var seen={}
 var err_rng=RandomNumberGenerator.new();err_rng.seed=err_seed
 var queue=[]
 var cur=0
 var last_hearts=3
 var steps=0
 var level_step=0
 var deaths=0
 while steps < 30000:
  steps+=1;level_step+=1
  var danger=attribute_hit(g)
  if not g.running:
   if g.action.text=="NEW JOURNEY": break
   if g.pending_advance:
    g.on_action()
   else:
    deaths+=1
    r.deaths.append({"level":cur,"t":snapped(level_step/60.0,0.1),"kind":danger})
    if deaths>12: break
    g.on_action()
    last_hearts=g.hearts
   level_step=0
  elif not g.unlock or g.playable_sea_exit():
   if g.level==5: fight_step(g,queue,err_rng,profile,[0,3,5])
   else: field_step(g,queue,err_rng,profile)
   g._process(1.0/60)
  else:
   g._process(1.0/60)
  for item in g.entities:
   var k=item.get_meta("kind")
   if k in ["orb","shield","shot","star"]: continue
   var id=item.get_instance_id()
   if not seen.has(id):
    seen[id]=true
    r.wave_log.append({"t":snapped(level_step/60.0,0.1),"lvl":cur,"k":k,"lane":int(item.get_meta("lane"))})
  if g.level!=cur: level_step=0
  cur=g.level
  if g.hearts<last_hearts:
   var snap=[]
   for item in g.entities:
    var k=item.get_meta("kind")
    if k in ["orb","shield","shot","star"]: continue
    snap.append({"k":k,"lane":int(item.get_meta("lane")),"z":snapped(item.position.z,0.1)})
   r.hits.append({"level":cur,"kind":danger,"t":snapped(level_step/60.0,0.1),"wave":snap,"lane":g.lane,"height":snapped(g.height,0.1)})
   last_hearts=g.hearts
  r.levels[cur]=true
 r.end=g.action.text
 r.steps=steps
 return r

func run():
 var args=OS.get_cmdline_user_args()
 var out=args[0] if args.size()>0 else "/tmp/w26_difficulty.json"
 var tmode=args[1] if args.size()>1 else "default"
 var only_profile=args[2] if args.size()>2 else ""
 var only_seed=int(args[3]) if args.size()>3 else -1
 var doc={"note":"machine bot data only; profiles bound input imperfection, not human fun","runs":[]}
 for profile in ["idle","erratic","delayed","skilled"]:
  if only_profile!="" and profile!=only_profile: continue
  for seed in [104729,223,811]:
   if only_seed>=0 and seed!=only_seed: continue
   var g=load("res://scenes/main.tscn").instantiate();root.add_child(g);await process_frame;g.set_process(false)
   g.mode="story";g.level=0;g.pieces=[];g.options.sound=false
   if g.get("tuning")!=null:
    g.tuning["l4_ease"]=tmode in ["l4_ease","both"]
    g.tuning["l5_intense"]=tmode in ["l5_intense","both"]
   g.start_level();g.stop_audio();g.rng.seed=seed
   var r=play_story(g,profile,seed*3+1)
   var hits_per={}
   for h in r.hits: hits_per[h.level]=hits_per.get(h.level,0)+1
   doc.runs.append({"tuning":tmode,"profile":profile,"seed":seed,"end":r.end,"deaths":r.deaths,"hits":r.hits,"wave_log":r.wave_log,"hits_per_level":hits_per,"levels_reached":r.levels.keys()})
   print("run ",profile," seed ",seed," end=",r.end," deaths=",r.deaths.size())
   g.queue_free();await process_frame
 var f=FileAccess.open(out,FileAccess.WRITE);f.store_string(JSON.stringify(doc,"  "));f.close()
 print("wrote ",out)
 quit(0)
func _init(): call_deferred("run")
