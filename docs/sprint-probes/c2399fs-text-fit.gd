extends SceneTree
# C2399fs: the earlier overflow sweep (c2399bt) compared Control rects with the
# viewport, so a label whose TEXT is wider than its own box (ellipsized or
# clipped) passed. This walks every visible Button and Label in each popup and
# compares the rendered text width with the box it has to fit in.
func _init(): call_deferred("run")
var g
func in_scroll(n: Node) -> bool:
 var p := n.get_parent()
 while p != null:
  if p is ScrollContainer: return true
  p = p.get_parent()
 return false
func font_of(n: Control) -> Font:
 var f = n.get_theme_font("font")
 return f if f != null else ThemeDB.fallback_font
func text_width(n: Control, s: String, fs: int) -> float:
 var f := font_of(n)
 return f.get_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
func scan(tag: String) -> int:
 var bad := 0
 var seen := 0
 for n in root.find_children("*", "Control", true, false):
  if not n.is_visible_in_tree(): continue

  if n is Button:
   var b := n as Button
   if b.text == "": continue
   seen += 1
   var fs := b.get_theme_font_size("font_size")
   var sb := b.get_theme_stylebox("normal")
   var pad := 0.0
   if sb != null: pad = sb.get_margin(SIDE_LEFT) + sb.get_margin(SIDE_RIGHT)
   var need := text_width(b, b.text, fs)
   var have := b.size.x - pad
   if need > have + 0.5:
    print("!! ", tag, " BUTTON '", b.text, "' needs ", need, " has ", have, " clip=", b.clip_text)
    bad += 1
  elif n is Label:
   var l := n as Label
   if l.text == "": continue
   seen += 1
   var fs := l.get_theme_font_size("font_size")
   if l.autowrap_mode == TextServer.AUTOWRAP_OFF:
    for line in l.text.split("\n"):
     var need := text_width(l, line, fs)
     if need > l.size.x + 0.5:
      print("!! ", tag, " LABEL '", line.substr(0, 46), "' needs ", need, " has ", l.size.x)
      bad += 1
      break
   else:
    # a single word wider than the wrap width is clipped, not wrapped
    for word in l.text.split(" "):
     var w := word.strip_edges()
     if w == "": continue
     var need := text_width(l, w, fs)
     if need > l.size.x + 0.5:
      print("!! ", tag, " LABEL-WORD '", w.substr(0, 30), "' needs ", need, " has ", l.size.x)
      bad += 1
      break
 print("   ", tag, ": ", seen, " text controls scanned, ", bad, " too wide")
 return bad
func seed_heavy():
 var hist: Array = []
 for i in range(30):
  var modes := ["story", "chill", "classic", "hard", "daily", "mission", "chase"]
  var m: String = modes[i % modes.size()]
  var row := {"mode": m, "score": 100 + i * 37, "distance": 40 + i * 11, "treats": i % 9, "seconds": 20 + i * 3,
   "completed_at": "2026-12-%02d 1%d:2%d:00" % [maxi(1, 29 - i), i % 10, i % 6], "outcome": "crashed into a tall block"}
  if m == "story": row["level"] = 1 + (i % 6)
  if m == "daily": row["outcome"] = "Daily cleared · 300m"
  hist.append(row)
 g.history = hist
 g.stats = {"story": {"best": 640, "distance": 320, "treats": 22, "seconds": 180, "runs": 9},
  "chill": {"best": 88, "distance": 210, "treats": 11, "seconds": 95, "runs": 4},
  "hard": {"best": 465, "distance": 98, "treats": 6, "seconds": 44, "runs": 3}}
 g.totals = {"runs": 16, "distance": 1840, "treats": 39, "seconds": 319}
 g.totals_scope = "Tracked from this engine update"
func shot(name: String):
 await RenderingServer.frame_post_draw
 var img = root.get_texture().get_image()
 img.save_png("/tmp/shots15/" + name + ".png")
func run():
 g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(14): await process_frame
 g.options.sound = false; g.options.motion = false
 seed_heavy()
 for dims in [Vector2i(390,844), Vector2i(320,568), Vector2i(844,390)]:
  root.size = dims
  for i in range(8): await process_frame
  print("== canvas ", root.get_visible_rect().size, " (window ", dims, ")")
  var total := 0
  total += scan("menu")
  g.open_settings()
  for i in range(6): await process_frame
  total += scan("settings")
  await shot("z42-settings-%d" % dims.x)
  g.open_stats()
  for i in range(6): await process_frame
  total += scan("stats-heavy")
  await shot("z42-stats-%d" % dims.x)
  g.return_menu()
  for i in range(6): await process_frame
  load("res://scripts/visuals/how_to_play.gd").open(g)
  for i in range(8): await process_frame
  total += scan("guide")
  await shot("z42-guide-%d" % dims.x)
  g.return_menu()
  for i in range(6): await process_frame
  g.mode = "chase"; g.level = 0; g.pieces = []
  g.start_level(); g.stop_audio()
  for f in range(200): g._process(1.0/60.0); await process_frame
  g.toggle_pause()
  for i in range(6): g._process(1.0/60.0); await process_frame
  total += scan("pause")
  await shot("z42-pause-%d" % dims.x)
  g.toggle_pause()
  for i in range(3): g._process(1.0/60.0); await process_frame
  g.finish_run("A tall block ended the run.")
  for i in range(8): g._process(1.0/60.0); await process_frame
  g.panel.modulate.a = 1.0
  await process_frame
  total += scan("results")
  await shot("z42-results-%d" % dims.x)
  g.return_menu()
  for i in range(6): await process_frame
  # C2399fv: the story encounter card was only ever checked for its rect, not
  # for text fit inside its own lines.
  g.mode = "story"; g.level = 3; g.pieces = g.PIECES.slice(0, 3)
  g.start_level(); g.stop_audio()
  for f in range(30): g._process(1.0/60.0); await process_frame
  g.show_story_encounter(3)
  for f in range(20): g._process(1.0/60.0); await process_frame
  total += scan("story encounter")
  await shot("z44-encounter-%d" % dims.x)
  g.return_menu()
  for i in range(6): await process_frame
  print("   overflow total ", total)
 print("done")
 quit()
