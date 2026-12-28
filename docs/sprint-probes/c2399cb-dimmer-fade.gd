extends SceneTree
func _init(): call_deferred("run")
var g
func run():
 DirAccess.make_dir_recursive_absolute("/tmp/shots/dim")
 g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(14): await process_frame
 g.options.sound=false; g.options.motion=false
 print("feel_allowed=", g.feel_allowed(), " alpha0=", g.dimmer.color.a)
 g.mode="normal"; g.level=0; g.pieces=[]; g.start_level(); g.stop_audio()
 for f in range(90): g._process(1.0/60.0); await process_frame
 g.toggle_pause()
 var pa := []
 for f in range(10):
  g._process(1.0/60.0); await process_frame
  pa.append(snappedf(g.dimmer.color.a, 0.01))
 print("pause alphas=", pa, " visible=", g.dimmer.visible)
 await RenderingServer.frame_post_draw
 root.get_texture().get_image().save_png("/tmp/shots/dim/pause.png")
 g.toggle_pause()
 var ra := []
 for f in range(10):
  g._process(1.0/60.0); await process_frame
  ra.append(snappedf(g.dimmer.color.a, 0.01))
 print("resume alphas=", ra, " visible=", g.dimmer.visible)
 await RenderingServer.frame_post_draw
 root.get_texture().get_image().save_png("/tmp/shots/dim/resume.png")
 quit(0)
