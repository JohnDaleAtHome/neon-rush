extends SceneTree
# C2399fc: the run says "SO CLOSE! CHAIN LOST" when a two-of-three treat chain
# expires; render the guide's MAGNET paragraph to check the new sentence reads
# in place and does not disturb the section.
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
 var idx_guess := 0
 for c in list.get_children():
  if c is Label and ("MAGNET (Chill" in c.text or "SO CLOSE" in c.text):
   target = c
 print("found label: ", target != null)
 print("mentions SO CLOSE: ", ("SO CLOSE" in target.text) if target != null else false)
 if target != null: idx_guess = target.text.find("SO CLOSE")
 if target != null:
  # The paragraph is long; put the sentence itself near the top of the view.
  var frac: float = float(idx_guess) / maxf(1.0, float(target.text.length()))
  scroll.scroll_vertical = int(target.position.y + frac * target.size.y) - 120
  for i in range(6): await process_frame
  print("scroll_vertical=", scroll.scroll_vertical, " label pos=", target.position, " size=", target.size)
  # Where the sentence sits inside the label, in canvas coordinates.
  print("char index of SO CLOSE: ", idx_guess, " of ", target.text.length())
 await shot("z25-guide-magnet")
 print("done")
 quit()
