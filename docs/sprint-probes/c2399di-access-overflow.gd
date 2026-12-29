extends SceneTree
# C2399di: the overflow sweep again, but with the accessibility settings a
# player who needs them would turn on - bigger action words, large touch
# buttons, yellow run stats - at the two smallest supported sizes and in
# landscape.
# NOTE: a hit on a Label whose scale is not 1 is the score pulse, not a clip.
# The progress line is 350 wide at x=20 and pulses to about 1.08, so its rect
# reaches 396 in a 390-wide viewport while the glyphs still end near 364.
# Check `scale` before calling an overflow real.
func _init(): call_deferred("run")
var g
func in_scroll(n: Node) -> bool:
 var p := n.get_parent()
 while p != null:
  if p is ScrollContainer: return true
  p = p.get_parent()
 return false
func scan(tag: String, vp: Vector2) -> int:
 var bad := 0
 for n in root.find_children("*", "Control", true, false):
  if not n.is_visible_in_tree(): continue
  if in_scroll(n): continue
  if n is ColorRect: continue
  if n is Container: continue
  var r: Rect2 = n.get_global_rect()
  if r.size.x < 4.0 or r.size.y < 4.0: continue
  if r.position.x < -1.0 or r.position.y < -1.0 or r.end.x > vp.x + 1.0 or r.end.y > vp.y + 1.0:
   print("!! ", tag, " ", n.get_class(), " '", (n.text.substr(0,40) if "text" in n else str(n.name)), "' rect=", r, " vp=", vp)
   bad += 1
 return bad
func run():
 g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(14): await process_frame
 g.options.sound = false; g.options.motion = false
 g.options.bigcues = true; g.options.large = true; g.options.contrast = true
 g.apply_options()
 for dims in [Vector2i(390,844), Vector2i(320,480), Vector2i(844,390)]:
  root.size = dims
  for i in range(8): await process_frame
  var vp := root.get_visible_rect().size
  var total := 0
  g.mode = "story"; g.level = 0; g.pieces = g.PIECES.duplicate()
  g.start_level(); g.stop_audio()
  for f in range(200):
   if g.hearts <= 1: g.hearts = 3
   g._process(1.0/60.0); await process_frame
  total += scan("running", vp)
  g.toggle_pause()
  for f in range(10): g._process(1.0/60.0); await process_frame
  total += scan("paused", vp)
  g.toggle_pause()
  for i in range(4): await process_frame
  g.return_menu()
  for i in range(8): await process_frame
  total += scan("menu", vp)
  print("== ", dims, " vp=", vp, " big+large+contrast issues=", total)
 print("done")
 quit()
