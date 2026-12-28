extends SceneTree
func _init(): call_deferred("run")
var g
func shot(n):
 await RenderingServer.frame_post_draw
 root.get_texture().get_image().save_png("/tmp/shots/%s.png" % n)
 print("saved ", n, " :: ", String(g.message.text).replace("\n"," / "))
func run():
 DirAccess.make_dir_recursive_absolute("/tmp/shots")
 g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(12): await process_frame
 g.options.sound=false; g.options.motion=false; g.options.buttons=false
 seed(11); g.rng.seed=11
 g.mode="story"; g.level=0; g.pieces=[]; g.start_level(); g.stop_audio()
 for i in range(10): await process_frame
 await shot("wording-meadow")
 g.level=1; g.pieces=g.PIECES.slice(0,1); g.start_level(); g.stop_audio()
 for i in range(10): await process_frame
 await shot("wording-dunes")
 g.hearts=1
 for k in range(6):
  g.hurt(0.0)
  for f in range(40): g._process(1.0/60.0)
  if g.hearts<=0: break
 for i in range(8): await process_frame
 await shot("wording-fail")
 quit(0)
