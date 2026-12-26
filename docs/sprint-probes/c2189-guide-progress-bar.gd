extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 load("res://scripts/visuals/how_to_play.gd").open(g)
 for i in range(6): await process_frame
 var panel: PanelContainer = g.popup_stack.back()
 var scroll: ScrollContainer = null
 for c in panel.get_children():
  if c is ScrollContainer: scroll = c
 assert(scroll != null)
 var list := scroll.get_child(0) as VBoxContainer
 var heading: Label = null
 for child in list.get_children():
  if child is Label and child.text == "READ THE TRACK": heading = child
 assert(heading != null)
 scroll.scroll_vertical = int(heading.position.y) - 8
 for i in range(6): await process_frame
 var track_body: Label = null
 var seen := false
 for child in list.get_children():
  if child is Label and child.text == "READ THE TRACK": seen = true; continue
  if seen and child is Label: track_body = child; break
 assert(track_body != null)
 print("BAR_NOTE ", "The thin bar under the run stats" in track_body.text)
 print("TRACK_LINES ", track_body.text.count("\n") + 1)
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2189-guide-progress-bar-%s-%s.png" % [args[0], args[1]]) == OK)
 quit()
