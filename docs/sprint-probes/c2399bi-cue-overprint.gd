extends SceneTree
func _init(): call_deferred("run")
var g
func true_rect(cue: Label3D) -> Rect2:
 var est: Rect2 = g.cue_screen_rect(cue)
 if est.size.x <= 0.0: return est
 var font: Font = cue.font if cue.font != null else ThemeDB.fallback_font
 var ems: float = font.get_string_size(cue.text, HORIZONTAL_ALIGNMENT_LEFT, -1, cue.font_size).x / float(cue.font_size)
 var em_px: float = est.size.y / 1.15
 var w: float = ems * em_px
 return Rect2(est.position + Vector2((est.size.x - w) * 0.5, 0), Vector2(w, est.size.y))
func run():
 DirAccess.make_dir_recursive_absolute("/tmp/shots")
 g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(14): await process_frame
 g.options.sound=false; g.options.motion=false
 seed(11); g.rng.seed=11
 g.mode="normal"; g.level=0; g.pieces=[]; g.start_level(); g.stop_audio()
 var bad := 0; var worst := 0.0; var first := -1; var frames := 900
 for f in range(frames):
  if g.hearts<=1: g.hearts=9
  if not g.running:
   g.mode="normal"; g.start_level(); g.stop_audio()
  g._process(1.0/60.0); await process_frame
  var rects: Array[Rect2] = []; var names: Array[String] = []
  for hz in g.entities:
   if not is_instance_valid(hz) or not hz.has_meta("action_cue"): continue
   var cue: Label3D = hz.get_meta("action_cue")
   if not is_instance_valid(cue) or not cue.visible: continue
   var r := true_rect(cue)
   if r.size.x <= 0.0: continue
   rects.append(r); names.append(cue.text)
  for i in range(rects.size()):
   for j in range(i+1, rects.size()):
    var inter: Rect2 = rects[i].intersection(rects[j])
    if inter.size.x <= 0.0 or inter.size.y <= 0.0: continue
    var smaller: float = minf(rects[i].size.x*rects[i].size.y, rects[j].size.x*rects[j].size.y)
    var frac: float = (inter.size.x*inter.size.y)/smaller
    if frac > worst: worst = frac
    if frac >= 0.28:
     bad += 1
     if first < 0:
      first = f
      await RenderingServer.frame_post_draw
      root.get_texture().get_image().save_png("/tmp/shots/overprint-first.png")
      print("first overprint frame=", f, " pair=", names[i], "/", names[j], " frac=%.2f" % frac)
 print("RESULT frames=%d overprint_frames=%d worst=%.2f" % [frames, bad, worst])
 quit(0)
