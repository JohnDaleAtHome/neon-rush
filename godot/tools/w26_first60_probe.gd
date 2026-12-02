extends SceneTree
# W26 step 16: first-60-seconds new-player measurement (data only).
# Runs story L0 with an idle (no-input) bot and logs the timeline a brand-new
# player experiences: intro texts, HUD hint, hazard spawns and arrivals,
# reaction-window entries, hearts and deaths. Also saves opening frames.
# Run: Godot -s tools/w26_first60_probe.gd -- <out.json> <frame_dir>
func _init(): call_deferred("run")
func run():
 var args=OS.get_cmdline_user_args()
 var out=args[0] if args.size()>0 else "/tmp/w26_first60.json"
 var fdir=args[1] if args.size()>1 else "/tmp/w26_first60"
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode="story";g.level=0;g.pieces=[];g.options.sound=false
 g.start_level();g.stop_audio();g.rng.seed=104729
 var doc={"note":"idle bot, machine data only; new-player experience inference is a hypothesis for Vic","events":[],"frames":[]}
 var seen={}
 var last_hearts=3
 var last_msg=g.message.text
 doc.events.append({"t":0.0,"ev":"hint","text":g.message.text})
 doc.events.append({"t":0.0,"ev":"story_line","text":g.story_line})
 var frame_marks=[1.0,3.0,5.0,7.0,10.0]
 var frame_i=0
 var t=0.0
 var dt=1.0/60.0
 var deaths=0
 while t<62.0 and deaths<3:
  t+=dt
  # idle: no input at all
  if not g.running:
   doc.events.append({"t":snapped(t,0.1),"ev":"death_screen","action":g.action.text,"hearts":g.hearts})
   deaths+=1
   g.on_action()
  else:
   g._process(dt)
  if g.message.text!=last_msg:
   last_msg=g.message.text
   if last_msg!="": doc.events.append({"t":snapped(t,0.1),"ev":"message","text":last_msg})
  for item in g.entities:
   var k=item.get_meta("kind")
   if k in ["orb","shield","shot","star"]: continue
   var id=item.get_instance_id()
   if not seen.has(id):
    seen[id]={"kind":k,"lane":int(item.get_meta("lane")),"spawn_t":t,"z9":false}
    doc.events.append({"t":snapped(t,0.1),"ev":"spawn","kind":k,"lane":int(item.get_meta("lane"))})
   elif not seen[id].z9 and item.position.z>-9:
    seen[id].z9=true
    doc.events.append({"t":snapped(t,0.1),"ev":"reaction_window","kind":seen[id].kind,"lane":seen[id].lane,"after_spawn":snapped(t-seen[id].spawn_t,0.2)})
  if g.hearts<last_hearts:
   doc.events.append({"t":snapped(t,0.1),"ev":"hit","hearts":g.hearts,"lane":g.lane})
   last_hearts=g.hearts
  if frame_i<frame_marks.size() and t>=frame_marks[frame_i]:
   await process_frame
   var p=fdir+"/f%02d.png" % frame_i
   root.get_viewport().get_texture().get_image().save_png(p)
   doc.frames.append({"t":frame_marks[frame_i],"path":p})
   frame_i+=1
 doc.events.append({"t":snapped(t,0.1),"ev":"end","hearts":g.hearts,"dew":g.dew})
 DirAccess.make_dir_recursive_absolute(fdir)
 var f=FileAccess.open(out,FileAccess.WRITE);f.store_string(JSON.stringify(doc,"  "));f.close()
 print("wrote ",out," deaths=",deaths)
 quit(0)
