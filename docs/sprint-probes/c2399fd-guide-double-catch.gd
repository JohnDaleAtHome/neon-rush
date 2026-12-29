extends SceneTree
# C2399fd: the Starlight round prints DOUBLE CATCH! +20 and TRIPLE CATCH! +30
# when several stars fall in one pass; render the guide's Guardian section to
# check the new sentence reads in place.
func _init(): call_deferred("run")
var g
func shot(name: String):
 await RenderingServer.frame_post_draw
 var img = root.get_texture().get_image()
 img.save_png("/tmp/shots15/" + name + ".png")
func run():
 g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(14): await process_frame
 g.options.sound = false; g.options.motion = false
 load("res://scripts/visuals/how_to_play.gd").open(g)
 for i in range(12): await process_frame
 var top: Control = g.popup_stack.back()
 var scroll := top.get_child(0) as ScrollContainer
 var list := scroll.get_child(0) as Control
 var target: Control = null
 for c in list.get_children():
  if c is Label and "THE SKY CLEARS" in c.text: target = c
 print("found: ", target != null)
 if target == null: quit(); return
 var idx: int = target.text.find("DOUBLE CATCH")
 print("mentions DOUBLE CATCH: ", idx >= 0, " char ", idx, " of ", target.text.length())
 var frac: float = float(maxi(idx, 0)) / maxf(1.0, float(target.text.length()))
 scroll.scroll_vertical = int(target.position.y + frac * target.size.y) - 260
 for i in range(6): await process_frame
 print("scroll_vertical=", scroll.scroll_vertical)
 await shot("z26-guide-double-catch")
 print("done")
 quit()
