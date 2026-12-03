extends SceneTree
# W26 step 25: daily-mode determinism (same layout all day claim).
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
func _init(): call_deferred("run")
func run():
 var args=OS.get_cmdline_user_args()
 var out=args[0] if args.size()>0 else "/tmp/w26_daily.json"
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode="daily";g.level=0;g.pieces=[];g.options.sound=false
 g.start_level();g.stop_audio()
 var doc={"daily_seed":g.rng.seed,"spawns":[],"hits":0,"hearts_end":3}
 var seen={}
 var last_hearts=3
 var t=0.0
 while t<30.0:
  t+=1.0/60.0
  if not g.running: break
  field_step(g)
  g._process(1.0/60.0)
  for item in g.entities:
   var k=item.get_meta("kind")
   if k in ["orb","shield","shot","star"]: continue
   var id=item.get_instance_id()
   if not seen.has(id):
    seen[id]=true
    doc.spawns.append({"t":snapped(t,0.1),"kind":k,"lane":int(item.get_meta("lane"))})
  if g.hearts<last_hearts:
   doc.hits+=1
   last_hearts=g.hearts
 doc.hearts_end=g.hearts
 var f=FileAccess.open(out,FileAccess.WRITE);f.store_string(JSON.stringify(doc,"  "));f.close()
 print("wrote ",out)
 quit(0)
