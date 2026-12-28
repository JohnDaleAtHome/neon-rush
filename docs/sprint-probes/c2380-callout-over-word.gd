extends SceneTree
func _init(): call_deferred("run")
func rect_of(g, lbl: Label3D) -> Rect2:
 if g.camera == null or not lbl.is_inside_tree(): return Rect2()
 var em_world: float = lbl.font_size * lbl.pixel_size
 var center: Vector2 = g.camera.unproject_position(lbl.global_position)
 var top: Vector2 = g.camera.unproject_position(lbl.global_position + Vector3.UP * em_world)
 var em_px: float = center.distance_to(top)
 if em_px <= 0.0: return Rect2()
 var w: float = em_px * 0.60 * maxf(float(lbl.text.length()), 1.0)
 var h: float = em_px * 1.15
 return Rect2(center - Vector2(w*0.5, h*0.5), Vector2(w, h))
func run():
 var args=OS.get_cmdline_user_args()
 var mode:String=args[0]
 var frames:int=int(args[1])
 var g=load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(20): await process_frame
 g.options.sound=false; g.options.motion=false
 seed(4242); g.rng.seed = 4242; g.mode=mode; g.start_level(); g.stop_audio()
 for k in range(4): await process_frame
 var bad:=0; var worst:=0.0; var worst_txt:=""; var popframes:=0
 for f in range(frames):
  if g.hearts <= 1: g.hearts = 9
  if g.shadow_gap<12.0: g.shadow_gap=40.0
  g._process(1.0/60.0)
  var cues:=[]; var pops:=[]
  for e in g.entities:
   if not is_instance_valid(e) or not e.has_meta("action_cue"): continue
   var kind:=str(e.get_meta("kind",""))
   if not kind in ["low","beam","tall"]: continue
   var cue: Label3D = e.get_meta("action_cue")
   if is_instance_valid(cue) and cue.visible:
    var r: Rect2 = rect_of(g, cue)
    if r.size.x>0.0: cues.append({"r":r,"t":cue.text})
  for p in g.score_pops:
   if not is_instance_valid(p.node): continue
   var pr: Rect2 = rect_of(g, p.node)
   if pr.size.x>0.0: pops.append({"r":pr,"t":str(p.node.text)})
  if pops.size()>0 and cues.size()>0: popframes+=1
  var frame_bad:=false
  for a in cues:
   for b in pops:
    var inter:Rect2 = a.r.intersection(b.r)
    if inter.size.x<=0.0 or inter.size.y<=0.0: continue
    var smaller:float = minf(a.r.size.x*a.r.size.y, b.r.size.x*b.r.size.y)
    if smaller<=0.0: continue
    var ratio:float = (inter.size.x*inter.size.y)/smaller
    if ratio>worst:
     worst=ratio; worst_txt="%s vs pop '%s' %.0f%%" % [a.t, b.t, ratio*100.0]
    if ratio>=0.28: frame_bad=true
  if frame_bad: bad+=1
 print("POPCUE mode=%s frames=%d frames_both=%d frames_over_28pct=%d worst=%.0f%% %s" % [mode, frames, popframes, bad, worst*100.0, worst_txt])
 quit(0)
