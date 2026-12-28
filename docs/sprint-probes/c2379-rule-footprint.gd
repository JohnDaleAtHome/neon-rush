extends SceneTree
func _init(): call_deferred("run")
func run():
 var args=OS.get_cmdline_user_args()
 var mode:String=args[0]
 var frames:int=int(args[1])
 var g=load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(20): await process_frame
 g.options.sound=false; g.options.motion=false
 g.mode=mode; g.start_level(); g.stop_audio()
 for k in range(4): await process_frame
 var rule_frames:=0; var total_frames:=0; var hides:=0
 for f in range(frames):
  g.hearts=9
  if g.shadow_gap<12.0: g.shadow_gap=40.0
  g._process(1.0/60.0)
  total_frames+=1
  var vis:=[]; var hid:=[]
  for e in g.entities:
   if not is_instance_valid(e) or not e.has_meta("action_cue"): continue
   var kind:=str(e.get_meta("kind",""))
   if not kind in ["low","beam","tall"]: continue
   var cue: Label3D = e.get_meta("action_cue")
   if not is_instance_valid(cue): continue
   var r: Rect2 = g.cue_screen_rect(cue)
   if r.size.x<=0.0: continue
   if cue.visible: vis.append({"r":r,"z":e.position.z})
   else: hid.append({"r":r,"z":e.position.z})
  var by_rule:=0
  for h in hid:
   for v in vis:
    if h.z >= v.z: continue
    var inter:Rect2 = h.r.intersection(v.r)
    if inter.size.x<=0.0 or inter.size.y<=0.0: continue
    var smaller:float = minf(h.r.size.x*h.r.size.y, v.r.size.x*v.r.size.y)
    if smaller>0.0 and (inter.size.x*inter.size.y)/smaller >= g.CUE_WORD_OVERLAP:
     by_rule+=1
     break
  hides+=by_rule
  if by_rule>0: rule_frames+=1
 print("FOOTPRINT mode=%s frames=%d frames_rule_hides=%d (%.1f%%) rule_hides_total=%d" % [mode, total_frames, rule_frames, 100.0*rule_frames/maxf(1,total_frames), hides])
 quit(0)
