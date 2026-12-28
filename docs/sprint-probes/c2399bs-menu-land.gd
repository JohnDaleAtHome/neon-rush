extends SceneTree
func _init(): call_deferred("run")
var g
func run():
 g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(16): await process_frame
 g.options.sound=false; g.options.motion=false
 for i in range(8): await process_frame
 print("VP=", root.get_visible_rect().size)
 var vp := root.get_visible_rect().size
 for n in [g.panel, g.mode_select, g.action]:
  if is_instance_valid(n):
   print(n.get_class(), " rect=", n.get_global_rect())
 await RenderingServer.frame_post_draw
 root.get_texture().get_image().save_png("/tmp/shots/menu-land.png")
 quit(0)
