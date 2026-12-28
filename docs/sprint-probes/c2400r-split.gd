extends SceneTree
func _init(): call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(30): await process_frame
 g.options.sound=false; g.options.motion=false
 seed(4242); g.rng.seed=4242
 g.mode="story"; g.level=0; g.pieces=[]; g.start_level(); g.stop_audio()
 for f in range(120):
  if g.hearts<=1: g.hearts=9
  if g.shadow_gap<12.0: g.shadow_gap=40.0
  g._process(1.0/60.0); await process_frame
 var full=int(Performance.get_monitor(Performance.RENDER_TOTAL_DRAW_CALLS_IN_FRAME))
 # hide every Control (HUD/canvas)
 var ctrls=[]; var stack=[g]
 while stack.size()>0:
  var n=stack.pop_back()
  for c in n.get_children(): stack.append(c)
  if n is CanvasItem: ctrls.append(n)
 var was=[]
 for n in ctrls: was.append(n.visible); n.visible=false
 for f in range(4): await process_frame
 var nohud=int(Performance.get_monitor(Performance.RENDER_TOTAL_DRAW_CALLS_IN_FRAME))
 for i in range(ctrls.size()): ctrls[i].visible=was[i]
 for f in range(4): await process_frame
 var back=int(Performance.get_monitor(Performance.RENDER_TOTAL_DRAW_CALLS_IN_FRAME))
 print("canvas_nodes=%d  draws full=%d  hud_hidden=%d  restored=%d" % [ctrls.size(), full, nohud, back])
 # resident meshes by world prefix
 var worlds={"NeonMeadow":0,"SilverDunes":0,"CinnamonGrove":0,"StormSea":0,"ShadowComet":0,"Guanghan":0,"other":0}
 var per={"NeonMeadow":0,"SilverDunes":0,"CinnamonGrove":0,"StormSea":0,"ShadowComet":0,"Guanghan":0,"other":0}
 var stack2=[g]
 while stack2.size()>0:
  var n=stack2.pop_back()
  for c in n.get_children(): stack2.append(c)
  if n is MeshInstance3D:
   var hit="other"
   var p=n.get_parent()
   var path=String(n.get_path())
   for w in worlds.keys():
    if w!="other" and path.find(w)>=0: hit=w; break
   if hit=="other":
    var nm=String(n.name)
    if nm.find("Pagoda")>=0 or nm.find("Pavilion")>=0: hit="Guanghan"
    elif nm.find("Dune")>=0 or nm.find("Cactus")>=0: hit="SilverDunes"
    elif nm.find("Spice")>=0 or nm.find("Grove")>=0: hit="CinnamonGrove"
    elif nm.find("Sea")>=0 or nm.find("Wave")>=0: hit="StormSea"
    elif nm.find("Comet")>=0 or nm.find("Star")>=0: hit="ShadowComet"
   worlds[hit]+=1
 print("resident mesh instances by world: ", worlds)
 quit(0)
