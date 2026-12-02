extends SceneTree
# W26 step 18: edge-case measurements (retry carryover + pause fairness).
# Machine data only. Run: Godot -s tools/w26_edge_probe.gd -- <out.json>
func field_step(g):
 var acts=[]
 for item in g.entities:
  var k=item.get_meta("kind")
  if k in ["orb","shield","shot","star"]: continue
  if item.position.z <= -9 or item.position.z >= 1: continue
  var il=int(item.get_meta("lane"))
  if il==g.lane:
   if k=="low" and g.height==0 and item.position.z > -0.45*g.speed: acts.append(0)
   elif k=="beam" and item.position.z > -0.45*g.speed: acts.append(2)
   elif k=="tall": acts.append(1 if il==2 else -1)
 for a in acts: g.input_action(a)
func snap(g) -> Dictionary:
 return {"level":g.level,"hearts":g.hearts,"dew":g.dew,"pieces":g.pieces.size(),"elapsed":snapped(g.elapsed,0.1),"speed":g.speed,"shadow_gap":snapped(g.shadow_gap,0.1),"lane":g.lane}
func _init(): call_deferred("run")
func run():
 var args=OS.get_cmdline_user_args()
 var out=args[0] if args.size()>0 else "/tmp/w26_edge.json"
 var doc={"note":"machine data only","retry":{},"pause":{}}
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode="story";g.level=0;g.pieces=[];g.options.sound=false
 g.start_level();g.stop_audio();g.rng.seed=223
 # 1) play skilled until dew>=2, then idle into death, retry, compare
 var t=0.0
 var dew_target=false
 var steps=0
 while steps<6000:
  steps+=1;t+=1.0/60.0
  if not g.running: break
  if not dew_target: field_step(g)
  g._process(1.0/60.0)
  if g.dew>=2: dew_target=true
  if dew_target and g.hearts<3: break
 doc.retry["before_death"]=snap(g)
 doc.retry["reached"]={"dew2":dew_target,"t":snapped(t,0.1),"hearts":g.hearts}
 # continue idle until death
 var guard_steps=0
 while g.running and guard_steps<12000:
  guard_steps+=1;g._process(1.0/60.0)
 doc.retry["at_death"]=snap(g)
 doc.retry["death_action"]=g.action.text
 g.on_action()
 doc.retry["after_retry"]=snap(g)
 # 2) pause fairness: play until a hazard is mid-window, freeze, verify
 var frozen={}
 var target=null
 var psteps=0
 while psteps<6000:
  psteps+=1
  if not g.running: break
  field_step(g)
  g._process(1.0/60.0)
  for item in g.entities:
   var k=item.get_meta("kind")
   if k in ["orb","shield","shot","star"]: continue
   if item.position.z > -7 and item.position.z < -4:
    target=item
    break
  if target: break
 if target:
  frozen["before"]={"z":snapped(target.position.z,0.2),"kind":target.get_meta("kind"),"hearts":g.hearts,"elapsed":snapped(g.elapsed,0.2)}
  g.toggle_pause()
  for i in range(120): g._process(1.0/60.0)
  frozen["after_2s_paused"]={"z":snapped(target.position.z,0.2),"hearts":g.hearts,"elapsed":snapped(g.elapsed,0.2),"running":g.running,"paused":g.paused}
  g.toggle_pause()
  field_step(g)
  for i in range(30): g._process(1.0/60.0)
  frozen["after_resume_0.5s"]={"z":snapped(target.position.z,0.2),"hearts":g.hearts}
 else:
  frozen["error"]="no mid-window hazard found"
 doc.pause=frozen
 var f=FileAccess.open(out,FileAccess.WRITE);f.store_string(JSON.stringify(doc,"  "));f.close()
 print("wrote ",out)
 quit(0)
