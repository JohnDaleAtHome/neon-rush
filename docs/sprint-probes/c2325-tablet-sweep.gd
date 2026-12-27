extends SceneTree
# C2325 probe: the C2233 sweep at tablet sizes and one more phone and report any control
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
 for size in [Vector2i(1024,768), Vector2i(768,1024), Vector2i(360,640)]:
  root.size=size
  for i in range(6): await process_frame
  check(g,"menu-%dx%d" % [size.x,size.y])
  g.open_settings()
  for i in range(8): await process_frame
  check(g,"settings-%dx%d" % [size.x,size.y])
  for child in g.popup_stack.duplicate(): child.queue_free()
  for i in range(6): await process_frame
  load("res://scripts/visuals/how_to_play.gd").open(g)
  for i in range(8): await process_frame
  check(g,"guide-%dx%d" % [size.x,size.y])
  for child in g.popup_stack.duplicate(): child.queue_free()
  for i in range(6): await process_frame
  # Gameplay surfaces: every mode's HUD, its pause card and its results card.
  for spec in [["easy",0],["normal",0],["hard",0],["chase",0],["mission",0],["story",0],["story",1],["story",4],["story",5]]:
   g.mode = spec[0]
   if spec[0] == "story":
    g.level = spec[1]; g.pieces = g.PIECES.slice(0, spec[1]+1)
   g.start_level(); g.options.sound=false; g.stop_audio(); g.spawn_time=9999.0
   g.score = 321; g.distance = 168.0; g.collected = 4; g.elapsed = 21.0
   g.shadow_gap = 12.0
   for i in range(40): g._process(1.0/60.0)
   await process_frame
   var tag := "%s-%s-%dx%d" % [spec[0], str(spec[1]), size.x, size.y]
   check(g,"play-"+tag)
   g.toggle_pause()
   for i in range(6): await process_frame
   check(g,"pause-"+tag)
   g.toggle_pause()
   for i in range(4): await process_frame
   g.finish_run("A tall block caught you.", "RUN OVER", "Tall block. Switch lanes.")
   for i in range(6): await process_frame
   g.adapt_layout()
   for i in range(4): await process_frame
   check(g,"results-"+tag)
 quit(0)
