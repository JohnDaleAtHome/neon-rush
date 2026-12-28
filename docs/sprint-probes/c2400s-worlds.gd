extends SceneTree
func _init(): call_deferred("run")
func run():
 DirAccess.make_dir_recursive_absolute("/tmp/shots/worlds")
 var g=load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(20): await process_frame
 g.options.sound=false; g.options.motion=false
 seed(4242); g.rng.seed=4242
 var names=["meadow","dunes","grove","sea","comet","palace"]
 for lvl in range(6):
  g.mode="story"; g.level=lvl; g.pieces=g.PIECES.slice(0,lvl); g.start_level(); g.stop_audio()
  for f in range(120):
   if g.hearts<=1: g.hearts=9
   if g.shadow_gap<12.0: g.shadow_gap=40.0
   g._process(1.0/60.0); await process_frame
  await RenderingServer.frame_post_draw
  root.get_texture().get_image().save_png("/tmp/shots/worlds/%d-%s.png" % [lvl,names[lvl]])
  print("saved", names[lvl])
 quit(0)
