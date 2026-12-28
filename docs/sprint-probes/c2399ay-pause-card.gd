extends SceneTree
func _init(): call_deferred("run")
var g
func shot(n):
 await RenderingServer.frame_post_draw
 root.get_texture().get_image().save_png("/tmp/shots/%s.png" % n)
 print("saved ", n, " :: ", String(g.message.text).replace("\n"," / ").substr(0,200))
func run():
 DirAccess.make_dir_recursive_absolute("/tmp/shots")
 g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(15): await process_frame
 g.options.sound=false; g.options.motion=false
 seed(81); g.rng.seed=81
 g.mode="story"; g.level=1; g.pieces=g.PIECES.slice(0,1); g.start_level(); g.stop_audio()
 for f in range(120):
  if g.hearts<=1: g.hearts=9
  g._process(1.0/60.0); await process_frame
 g.toggle_pause()
 for i in range(10): await process_frame
 await shot("pause-%s" % str(int(g.get_viewport().get_visible_rect().size.x)))
 quit(0)
