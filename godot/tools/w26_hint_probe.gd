extends SceneTree
# W26 step 22: per-level hint text vs the hazards that actually arrive first.
# Machine data only. Run: Godot -s tools/w26_hint_probe.gd -- <out.json>
const HINTS=["Gather six dew drops. Jump the bales, dodge the bees.","Silver Moon: long hops over the crater lips.","Cinnamon Moon: slide under branches. Help the firefly.","Storm Moon: jump waves. Slide under lightning arches.","Gather light. Hits let the shadow closer.","Five lights open the palace. FIRE when the shield falls."]
func _init(): call_deferred("run")
func run():
 var args=OS.get_cmdline_user_args()
 var out=args[0] if args.size()>0 else "/tmp/w26_hints.json"
 var doc={"note":"machine data only; wording is Vic's call","levels":[]}
 for lvl in [1,2,3,4]:
  var g = load("res://scenes/main.tscn").instantiate()
  root.add_child(g)
  for i in range(8): await process_frame
  g.set_process(false)
  g.mode="story";g.level=lvl;g.pieces=[];g.options.sound=false
  g.start_level();g.stop_audio();g.rng.seed=104729
  var rec={"level":lvl,"hint":HINTS[lvl],"hint_matches_game":g.message.text==HINTS[lvl],"spawns":[],"first_bridge_t":null}
  var seen={}
  var t=0.0
  while t<30.0 and rec.spawns.size()<8:
   t+=1.0/60.0
   if not g.running: break
   g._process(1.0/60.0)
   for item in g.entities:
    var k=item.get_meta("kind")
    if k in ["orb","shield","shot","star"]: continue
    var id=item.get_instance_id()
    if not seen.has(id):
     seen[id]=true
     rec.spawns.append({"t":snapped(t,0.1),"kind":k,"lane":int(item.get_meta("lane"))})
     if k=="bridge" and rec.first_bridge_t==null: rec.first_bridge_t=snapped(t,0.1)
  doc.levels.append(rec)
  g.queue_free()
  await process_frame
 var f=FileAccess.open(out,FileAccess.WRITE);f.store_string(JSON.stringify(doc,"  "));f.close()
 print("wrote ",out)
 quit(0)
