extends SceneTree
# Count frames where two visible action words overlap on screen.
func _init(): call_deferred("run")
func rect_of(g, cue: Label3D) -> Rect2:
 if g.camera == null or not cue.is_inside_tree(): return Rect2()
 var em_world: float = cue.font_size * cue.pixel_size * cue.scale.y
 var center: Vector2 = g.camera.unproject_position(cue.global_position)
 var top: Vector2 = g.camera.unproject_position(cue.global_position + Vector3.UP * em_world)
 var em_px: float = center.distance_to(top)
 var w: float = em_px * 0.60 * maxf(float(cue.text.length()), 1.0)
 var h: float = em_px * 1.15
 return Rect2(center - Vector2(w * 0.5, h * 0.5), Vector2(w, h))
func run():
 var args = OS.get_cmdline_user_args()
 var mode: String = args[0] if args.size() > 0 else "chase"
 var frames: int = int(args[1]) if args.size() > 1 else 1200
 var g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(20): await process_frame
 g.options.sound = false; g.options.motion = false
 g.mode = mode; g.start_level(); g.stop_audio()
 for k in range(4): await process_frame
 var bad := 0
 var worst := 0.0
 var worst_txt := ""
 var samples := 0
 for f in range(frames):
  g.hearts = 9
  if g.shadow_gap < 12.0: g.shadow_gap = 40.0
  g._process(1.0/60.0)
  var items := []
  for e in g.entities:
   if not is_instance_valid(e) or not e.has_meta("action_cue"): continue
   var cue: Label3D = e.get_meta("action_cue")
   if not is_instance_valid(cue) or not cue.visible: continue
   var r := rect_of(g, cue)
   if r.size.x > 0.5: items.append({"r": r, "txt": cue.text, "z": e.position.z, "lane": int(e.get_meta("lane",-9)), "kind": str(e.get_meta("kind",""))})
  if items.size() >= 2: samples += 1
  var frame_bad := false
  for i in range(items.size()):
   for j in range(i+1, items.size()):
    var a: Rect2 = items[i].r; var b: Rect2 = items[j].r
    var inter := a.intersection(b)
    if inter.size.x <= 0.0 or inter.size.y <= 0.0: continue
    var area: float = inter.size.x * inter.size.y
    var smaller: float = minf(a.size.x*a.size.y, b.size.x*b.size.y)
    var ratio: float = area / maxf(smaller, 0.001)
    if ratio > worst:
     worst = ratio
     worst_txt = "%s(l%d z%.1f) vs %s(l%d z%.1f) %.0f%%" % [items[i].txt, items[i].lane, items[i].z, items[j].txt, items[j].lane, items[j].z, ratio*100.0]
    if ratio >= 0.28: frame_bad = true
  if frame_bad: bad += 1
 print("CUEOVERLAP mode=%s frames=%d multi_word_frames=%d frames_over_28pct=%d worst=%.0f%% %s" % [mode, frames, samples, bad, worst*100.0, worst_txt])
 quit(0)
