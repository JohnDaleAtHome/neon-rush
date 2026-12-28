extends SceneTree
func _init(): call_deferred("run")
func run():
 DirAccess.make_dir_recursive_absolute("/tmp/shots")
 var g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(15): await process_frame
 g.options.sound=false; g.options.motion=false
 seed(51); g.rng.seed=51
 g.mode="story"; g.level=1; g.pieces=g.PIECES.slice(0,1); g.start_level(); g.stop_audio()
 for f in range(40):
  g._process(1.0/60.0); await process_frame
 g.hearts=1
 for k in range(6):
  g.hurt(0.0)
  for f in range(40): g._process(1.0/60.0)
  if g.hearts<=0: break
 print("hearts=", g.hearts, " running=", g.running)
 for i in range(10): await process_frame
 await RenderingServer.frame_post_draw
 root.get_texture().get_image().save_png("/tmp/shots/story-defeat.png")
 print("msg=", String(g.message.text).replace("\n"," / "))
 quit(0)
