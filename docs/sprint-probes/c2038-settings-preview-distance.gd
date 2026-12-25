extends SceneTree
# C2038: the RUN STATS preview in Settings still showed "48 m" after C2018
# tightened the live HUD distance cell to "268m".
# Usage: -- before | after | <scroll>
func _init(): call_deferred("run")
func run():
 var args: PackedStringArray = OS.get_cmdline_user_args()
 var tag: String = args[0]
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.set_process(false)
 g.options.sound=false; g.options.light=false; g.options.motion=false; g.options.stars=false
 g.open_settings()
 for i in range(6): await process_frame
 var scroll: ScrollContainer = null
 for n in g.find_children("*", "ScrollContainer", true, false):
  if n.is_visible_in_tree(): scroll = n; break
 if scroll != null: scroll.scroll_vertical = 900
 for i in range(3): await process_frame
 var preview := ""
 for n in g.find_children("*", "Label", true, false):
  if str(n.name) == "RunStatsPreview": preview = str(n.text).replace("\n"," | ")
 print(tag, ": preview: ", preview)
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2038-settings-%s.png" % tag) == OK)
 quit()
