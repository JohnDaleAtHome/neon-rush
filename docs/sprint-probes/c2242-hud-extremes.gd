extends SceneTree
# C2233 probe: sweep the game's screens at phone sizes and report any control
# whose text needs more room than it has, or that sits outside the viewport.
func _init(): call_deferred("run")
func check(g, tag: String):
 var vp: Rect2 = Rect2(Vector2.ZERO, root.get_visible_rect().size)
 var issues: Array = []
 var stack: Array = [g]
 while not stack.is_empty():
  var node = stack.pop_back()
  if node is Control:
   var c: Control = node
   if c.is_visible_in_tree():
    stack.append_array(c.get_children())
    # Items scrolled below the fold inside a scroll view are clipped on purpose.
    var scrolled := false
    var up: Node = c.get_parent()
    while up != null:
     if up is ScrollContainer: scrolled = true; break
     up = up.get_parent()
    if scrolled: continue
    var txt := ""
    if c is Label: txt = c.text
    elif c is Button: txt = c.text
    if txt.strip_edges() != "":
     var need: Vector2 = c.get_minimum_size()
     var clipped_x: bool = need.x > c.size.x + 1.0
     if clipped_x:
      issues.append("%s CLIPPED %s size=(%.0f,%.0f) needs=(%.0f,%.0f) text=%s" % [tag, c.get_class(), c.size.x, c.size.y, need.x, need.y, txt.replace("\n"," / ")])
    var r: Rect2 = c.get_global_rect()
    if r.size.x > 0.0 and txt.strip_edges() != "" and (r.position.x < -1.0 or r.position.y < -1.0 or r.end.x > vp.size.x + 1.0 or r.end.y > vp.size.y + 1.0):
     issues.append("%s OUTSIDE %s rect=%s vp=%s text=%s" % [tag, c.get_class(), str(r), str(vp.size), txt.replace("\n"," / ")])
  else:
   stack.append_array(node.get_children())
 for line in issues: print("SWEEP " + line)
 print("SWEEP %s done issues=%d" % [tag, issues.size()])
func run():
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.options.sound=false
 for size in [Vector2i(320,568), Vector2i(844,390)]:
  root.size=size
  for i in range(6): await process_frame
  # Daily at a long streak, mid-route.
  g.mode="daily"; g.start_level(); g.options.sound=false; g.stop_audio(); g.spawn_time=9999.0
  g.stats["daily_streak"]=8; g.stats["daily_last_date"]="2026-12-26"; g.stats["daily"]={"best":3450,"distance":300,"treats":18,"seconds":48,"runs":3}
  g.distance=150.0; g.score=1200; g.collected=5; g.elapsed=20.0
  for i in range(30): g._process(1.0/60.0)
  await process_frame
  check(g,"daily-streak8-%dx%d" % [size.x,size.y])
  g.finish_run("A tall block caught you.", "RUN OVER", "Tall block. Switch lanes.")
  for i in range(6): await process_frame
  g.adapt_layout()
  for i in range(4): await process_frame
  check(g,"daily-results-%dx%d" % [size.x,size.y])
  g.show_menu() if g.has_method("show_menu") else null
  for i in range(6): await process_frame
  # Chase inside TOO CLOSE with treats still needed.
  g.mode="chase"; g.start_level(); g.options.sound=false; g.stop_audio(); g.spawn_time=9999.0
  g.shadow_gap=4.4; g.closest_shadow_gap=4.4; g.near_miss_streak=9; g.best_near_miss_streak=9
  g.distance=410.0; g.score=2400; g.collected=6
  for i in range(30): g._process(1.0/60.0)
  await process_frame
  check(g,"chase-tight-%dx%d" % [size.x,size.y])
  g.toggle_pause()
  for i in range(6): await process_frame
  check(g,"chase-pause-%dx%d" % [size.x,size.y])
  g.toggle_pause()
  for i in range(4): await process_frame
  # Starlight with a double-digit catch count.
  g.mode="story"; g.level=5; g.pieces=g.PIECES.slice(0,6)
  g.start_level(); g.options.sound=false; g.stop_audio(); g.spawn_time=9999.0
  g.begin_finale()
  for i in range(6): await process_frame
  g.finale_stars=12; g.score=3400
  for i in range(6): g._process(1.0/60.0)
  await process_frame
  check(g,"finale-12stars-%dx%d" % [size.x,size.y])
  for child in g.popup_stack.duplicate(): child.queue_free()
  for i in range(6): await process_frame
 quit(0)
