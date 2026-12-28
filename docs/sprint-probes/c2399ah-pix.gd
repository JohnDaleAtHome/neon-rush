extends SceneTree
func _init(): call_deferred("run")
func run():
 var tag=OS.get_environment("PIXTAG")
 DirAccess.make_dir_recursive_absolute("/tmp/shots/"+tag)
 var g=load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(20): await process_frame
 g.options.sound=false
 g.options.motion=true   # reduced motion: scenery holds still, so the frame is comparable run to run
 seed(4242); g.rng.seed=4242
 g.mode="story"; g.level=0; g.pieces=[]; g.start_level(); g.stop_audio()
 g.speed=0.0
 for f in range(120):
  if g.hearts<=1: g.hearts=9
  g._process(1.0/60.0); await process_frame
 await RenderingServer.frame_post_draw
 root.get_texture().get_image().save_png("/tmp/shots/%s/meadow.png" % tag)
 print("saved ", tag, " draws=", int(Performance.get_monitor(Performance.RENDER_TOTAL_DRAW_CALLS_IN_FRAME)))
 quit(0)
