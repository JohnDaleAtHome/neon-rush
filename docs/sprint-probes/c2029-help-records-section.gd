extends SceneTree
# C2029: the guide had no section on records and history, so the BEST/LONGEST
# tags and the "vs your last run" line were undocumented.
# Usage: -- before | after
func _init(): call_deferred("run")
func run():
 var tag: String = OS.get_cmdline_user_args()[0]
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.set_process(false)
 g.options.sound=false; g.options.light=false; g.options.motion=false
 load("res://scripts/visuals/how_to_play.gd").open(g)
 for i in range(6): await process_frame
 var scroll: ScrollContainer = null
 for n in g.find_children("*", "ScrollContainer", true, false):
  if n.is_visible_in_tree(): scroll = n; break
 var heading: Label = null
 for n in g.find_children("*", "Label", true, false):
  if str(n.text) == "RECORDS & HISTORY": heading = n; break
 print(tag, ": section present=", heading != null, " scroll=", scroll != null)
 if heading != null and scroll != null:
  scroll.scroll_vertical = int(heading.position.y) - 12
  for i in range(3): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2029-help-%s.png" % tag) == OK)
 quit()
