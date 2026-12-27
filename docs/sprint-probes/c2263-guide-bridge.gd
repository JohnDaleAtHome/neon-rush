extends SceneTree
# C2263 probe: the guide's READ THE TRACK section at 320x568, scrolled to the
# heading, so the new run-stats-chip paragraph can be read and checked for
# clipping. Also reports the widest label in the section.
func _init(): call_deferred("run")
func run():
 var args=OS.get_cmdline_user_args()
 var out: String = args[0] if args.size() > 0 else "/tmp/look/c2247"
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.options.sound=false
 load("res://scripts/visuals/how_to_play.gd").open(g)
 for i in range(10): await process_frame
 var sc: ScrollContainer = null
 var heading: Label = null
 var stack: Array = [g]
 while not stack.is_empty():
  var n = stack.pop_back()
  for c in n.get_children(): stack.append(c)
  if n is ScrollContainer and sc == null: sc = n
  if n is Label and n.text == "GUARDIAN FIGHTS" and heading == null: heading = n
 if sc == null or heading == null:
  print("MISS sc=%s heading=%s" % [str(sc), str(heading)])
  quit(0)
  return
 # The heading's offset inside the scrolled content, measured from the content
 # node itself so the scroll lands on the section rather than clamping.
 var content: Control = sc.get_child(0) as Control
 var offset: int = int(heading.global_position.y - content.global_position.y)
 sc.scroll_vertical = maxi(0, offset - 20)
 for i in range(10): await process_frame
 var vp: Vector2 = root.get_visible_rect().size
 print("VIEW scroll=%d vp=%s" % [sc.scroll_vertical, str(vp)])
 var stack2: Array = [sc]
 var widest := 0.0
 var clipped := ""
 while not stack2.is_empty():
  var n = stack2.pop_back()
  for c in n.get_children(): stack2.append(c)
  if n is Label and n.is_visible_in_tree():
   var need: float = n.get_minimum_size().x
   widest = maxf(widest, need)
   if need > sc.size.x + 1.0 and clipped == "": clipped = n.text.substr(0, 40)
 print("WIDEST %.0f scroll_width=%.0f clipped=%s" % [widest, sc.size.x, clipped if clipped != "" else "none"])
 root.get_viewport().get_texture().get_image().save_png("%s.png" % out)
 quit(0)
