extends SceneTree
# C2399ed: the guide now says where the SLIDE pad appears. Opens the guide at
# the current window size, prints the TOUCH section's text and saves a shot
# scrolled to it, so the added line can be checked for fit, not just for words.
func _init(): call_deferred("run")
var g
func collect(node: Node, out: Array):
 if node is Label: out.append(node.text)
 if node is ScrollContainer: pass
 for c in node.get_children(): collect(c, out)
func find_label(node: Node, needle: String) -> Label:
 if node is Label and needle in node.text: return node
 for c in node.get_children():
  var l = find_label(c, needle)
  if l != null: return l
 return null
func find_scroll(node: Node) -> ScrollContainer:
 if node is ScrollContainer: return node
 for c in node.get_children():
  var s = find_scroll(c)
  if s != null: return s
 return null
func run():
 DirAccess.make_dir_recursive_absolute("/tmp/shots")
 g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(14): await process_frame
 g.options.sound = false; g.options.motion = false
 load("res://scripts/visuals/how_to_play.gd").open(g)
 for i in range(10): await process_frame
 var texts: Array = []
 collect(g, texts)
 for t in texts:
  if "SLIDE pad" in t:
   print("FOUND: ", t.split("FIRE stays visible during Guardian fights.")[1])
 var scroll = find_scroll(g)
 var target := find_label(g, "SLIDE pad")
 if scroll != null and target != null:
  var offset: float = target.get_global_rect().position.y - scroll.get_global_rect().position.y
  scroll.scroll_vertical = int(scroll.scroll_vertical + offset) - 40
  for i in range(6): await process_frame
  print("scroll=", scroll.scroll_vertical, " max=", scroll.get_v_scroll_bar().max_value)
 await RenderingServer.frame_post_draw
 root.get_texture().get_image().save_png("/tmp/shots/guide-slide.png")
 print("done")
 quit()
