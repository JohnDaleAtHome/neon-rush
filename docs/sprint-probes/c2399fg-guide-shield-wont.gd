extends SceneTree
# C2399fg: in the TOO CLOSE band with a shield up, the status line says
# "TREATS REPEL SHADOW · SHIELD WON'T". Render the guide's CHASE paragraph to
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
  if c is Label and ("SHIELD WON'T" in c.text or "At 2.5m the Shadow catches you" in c.text): target = c
 print("found: ", target != null)
 if target == null: quit(); return
 var idx: int = target.text.find("SHIELD WON'T")
 var anchor := "SHIELD WON'T"
 if idx < 0:
  # Before C2399fg the sentence is absent; frame the same paragraph anyway.
  idx = target.text.find("At 2.5m the Shadow catches you"); anchor = "At 2.5m"
 var frac: float = float(idx) / maxf(1.0, float(target.text.length()))
 scroll.scroll_vertical = int(target.position.y + frac * target.size.y) - 200
 for i in range(6): await process_frame
 print("scroll_vertical=", scroll.scroll_vertical, " anchor=", anchor, " char=", idx, " of ", target.text.length())
 await shot("z28-guide-shield-wont")
 print("done")
 quit()
