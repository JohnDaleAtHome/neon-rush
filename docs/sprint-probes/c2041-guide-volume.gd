extends SceneTree
# C2041: the guide documented Sound on/off but not the new Low sound volume setting.
# Usage: -- before | after
func _init(): call_deferred("run")
func run():
 var args: PackedStringArray = OS.get_cmdline_user_args()
 var tag: String = args[0]
 var help = load("res://scripts/visuals/how_to_play.gd")
 var line := ""
 for entry in str(help.SECTIONS[0][1]).split("\n"):
  if entry.begins_with("Sound on / off"): line = entry
 print(tag, ": sound line: ", line)
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.stars = false
 load("res://scripts/visuals/how_to_play.gd").open(g)
 for i in range(8): await process_frame
 var scroll: ScrollContainer = null
 for n in g.find_children("*", "ScrollContainer", true, false):
  if n.is_visible_in_tree(): scroll = n; break
 var shot := 0
 for offset in [0, 700]:
  if scroll != null: scroll.scroll_vertical = offset
  for i in range(4): await process_frame
  await RenderingServer.frame_post_draw
  assert(root.get_texture().get_image().save_png("/downloads/c2041-guide-%s-%d.png" % [tag, shot]) == OK)
  shot += 1
 quit()
