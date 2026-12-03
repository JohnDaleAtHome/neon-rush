extends SceneTree
# W26 step 26: daily completion + story-replay reset edges (machine data).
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
func fight_step(g):
 var dodge=-1
 var acts=[]
 for item in g.entities:
  var k=item.get_meta("kind")
  if k in ["orb","shield","shot","star"]: continue
  if item.position.z <= -9 or item.position.z >= 1: continue
  var il=int(item.get_meta("lane"))
  if (k=="ring" or item.get_meta("guardian_aim",false)) and g.height==0 and item.position.z > -8:
   acts.append(0)
  elif il==g.lane:
   if k=="low" and g.height==0 and item.position.z > -0.45*g.speed: acts.append(0)
   elif k=="tall": dodge=(il+1)%3
 var desired=g.boss_lane
 if dodge>=0 and dodge!=g.lane: acts.append(signi(dodge-g.lane))
 elif desired!=g.lane: acts.append(signi(desired-g.lane))
 elif g.lane==desired and g.last_open and g.boss_hits==0 and g.fire_time==0 and absf(g.boss.position.x-g.player.position.x)<0.5:
  acts.append(3)
 for a in acts: g.input_action(a)
func _init(): call_deferred("run")
func run():
 var doc={"note":"machine data only","daily":{},"story_replay":{}}
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 # 1) daily completion
 g.mode="daily";g.level=0;g.pieces=[];g.options.sound=false
 g.start_level();g.stop_audio()
 var steps=0
 while g.running and steps<6000:
  steps+=1
  field_step(g)
  g._process(1.0/60.0)
 doc.daily["finished"]=not g.running
 doc.daily["distance"]=int(g.distance)
 doc.daily["beat_has_ritual_text"]=g.message.text.find("Daily ritual cleared")>=0
 doc.daily["last_date_set"]=g.stats.get("daily_last_date","")==g.daily_date()
 doc.daily["action"]=g.action.text
 g.on_action()
 doc.daily["after_retry"]={"distance":int(g.distance),"running":g.running}
 # 2) story full completion then NEW JOURNEY reset
 g.mode="story";g.level=0;g.pieces=[];g.options.sound=false
 g.start_level();g.stop_audio();g.rng.seed=223
 var steps2=0
 var card_seen=false
 while steps2<60000:
  steps2+=1
  if not g.running:
   if is_instance_valid(g.reunion_card) and g.reunion_card.visible:
    card_seen=true
    break
   if g.action.text=="NEW JOURNEY": break
   g.on_action()
  elif not g.unlock or g.playable_sea_exit():
   if g.level==5: fight_step(g)
   else: field_step(g)
   g._process(1.0/60.0)
  else:
   g._process(1.0/60.0)
 doc.story_replay["reunion_card_shown"]=card_seen
 doc.story_replay["level_at_end"]=g.level
 doc.story_replay["pieces_at_end"]=g.pieces.size()
 if card_seen:
  g.reunion_card.primary.pressed.emit()
 elif g.action.text=="NEW JOURNEY":
  g.on_fresh_pressed()
 doc.story_replay["after_new_journey"]={"level":g.level,"pieces":g.pieces.size(),"boss_null":g.boss==null,"finale":g.finale,"running":g.running}
 var f=FileAccess.open("/tmp/w26_completion.json",FileAccess.WRITE);f.store_string(JSON.stringify(doc,"  "));f.close()
 print("wrote /tmp/w26_completion.json")
 quit(0)
