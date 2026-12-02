extends SceneTree
# W26 step 24: shadow-gap behaviour across the L4 end beat + unlock crossing.
func field_step(g):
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
   elif k=="tall": acts.append(1 if il==2 else -1)
 for a in acts: g.input_action(a)
func _init(): call_deferred("run")
func run():
 var doc={"note":"machine data only"}
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode="story";g.level=0;g.pieces=[];g.options.sound=false
 g.start_level();g.stop_audio();g.rng.seed=223
 var t=0.0
 var steps=0
 var beat=null
 while steps<60000:
  steps+=1;t+=1.0/60.0
  if not g.running:
   if g.action.text=="NEW JOURNEY": break
   if g.level==4 and g.pending_advance:
    beat={"action":g.action.text,"shadow_before":snapped(g.shadow_gap,0.2),"hearts":g.hearts,"elapsed":snapped(g.elapsed,0.1)}
    # hold the beat 3s of real frames without acting
    for i in range(180): g._process(1.0/60.0)
    beat["shadow_after_3s_beat"]=snapped(g.shadow_gap,0.2)
    beat["hearts_after_3s_beat"]=g.hearts
    g.on_action()
    beat["unlock_after_action"]=g.unlock
    # crossing: 6s
    var gaps=[]
    for i in range(360):
     field_step(g)
     g._process(1.0/60.0)
     if i%60==0: gaps.append(snapped(g.shadow_gap,0.2))
    beat["shadow_during_6s_crossing"]=gaps
    beat["entities_during_crossing"]=g.entities.size()
    beat["level_after_crossing"]=g.level
    beat["pieces_after_crossing"]=g.pieces.size()
    break
   else:
    g.on_action()
  elif g.level==4 and not g.pending_advance:
   field_step(g)
   g._process(1.0/60.0)
  else:
   field_step(g)
   g._process(1.0/60.0)
 doc["mochi_beat"]=beat
 var f=FileAccess.open("/tmp/w26_shadow_edge.json",FileAccess.WRITE);f.store_string(JSON.stringify(doc,"  "));f.close()
 print("wrote /tmp/w26_shadow_edge.json beat=",beat!=null)
 quit(0)
