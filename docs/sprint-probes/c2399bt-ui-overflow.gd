extends SceneTree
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
  if r.position.x < -1.0 or r.position.y < -1.0 or r.end.x > vp.x + 1.0 or r.end.y > vp.y + 1.0 or r.size.x > vp.x + 1.0:
   print("!! ", tag, " ", n.get_class(), " '", (n.text.substr(0,30) if "text" in n else str(n.name)), "' rect=", r, " vp=", vp)
   bad += 1
 return bad
func run():
 g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(14): await process_frame
 g.options.sound=false; g.options.motion=false
 for dims in [Vector2i(1280,500), Vector2i(844,390), Vector2i(390,844)]:
  root.size = dims
  for i in range(6): await process_frame
  var vp := root.get_visible_rect().size
  var total := 0
  # in-run HUD and pads
  g.mode="mission"; g.level=0; g.pieces=[]; g.start_level(); g.stop_audio()
  for f in range(220): g._process(1.0/60.0); await process_frame
  total += scan("running", vp)
  g.return_menu()
  for i in range(6): await process_frame
  # paused mid-run
  g.mode="chase"; g.level=0; g.pieces=[]; g.start_level(); g.stop_audio()
  for f in range(150): g._process(1.0/60.0); await process_frame
  g.toggle_pause()
  for i in range(6): g._process(1.0/60.0); await process_frame
  total += scan("pause", vp)
  g.toggle_pause()
  for i in range(3): g._process(1.0/60.0); await process_frame
  # run over
  var guard := 0
  while g.running and guard < 2400:
   if g.hearts <= 1: g.hearts = 0
   g._process(1.0/60.0); await process_frame
   guard += 1
  for i in range(8): g._process(1.0/60.0); await process_frame
  total += scan("runover", vp)
  # story encounter card
  g.return_menu()
  for i in range(6): await process_frame
  g.show_story_encounter(0)
  for i in range(8): await process_frame
  total += scan("encounter", vp)
  print("== ", dims, " vp=", vp, " issues=", total, " running=", g.running)
 quit(0)
