extends SceneTree
func _init(): call_deferred("run")
func run():
 DirAccess.make_dir_recursive_absolute("/tmp/shots/ground")
 var g=load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(20): await process_frame
 g.options.sound=false; g.options.motion=false
 seed(3); g.rng.seed=3
 var names=["meadow","dunes","grove","sea"]
 for lvl in range(4):
  g.mode="story"; g.level=lvl; g.pieces=g.PIECES.slice(0,lvl); g.start_level(); g.stop_audio()
  for f in range(90):
   if g.hearts<=1: g.hearts=9
   if g.shadow_gap<12.0: g.shadow_gap=40.0
   g._process(1.0/60.0); await process_frame
  await RenderingServer.frame_post_draw
  root.get_texture().get_image().save_png("/tmp/shots/ground/%d-%s.png" % [lvl,names[lvl]])
  print("saved ", names[lvl])
 quit(0)
