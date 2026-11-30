extends SceneTree
# Synthetic visual capture: W11 repair frames. Not a committed suite.
func _init():call_deferred("run")
func run():
 var size=DisplayServer.window_get_size()
 root.content_scale_size=size
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g);await process_frame
 g.set_process(false)
 g.rng.seed=104729
 for lvl in [3,4]:
  g.mode="story";g.level=lvl;g.pieces=[];g.start_level();g.options.sound=false;g.stop_audio()
  for i in 240: g._process(1.0/60)
  await RenderingServer.frame_post_draw
  root.get_texture().get_image().save_png("/tmp/w11r-l%d-%dx%d.png" % [lvl+1,size.x,size.y])
  print("CAPTURE ",lvl+1)
 print("CAPTURE_DONE")
 quit()
