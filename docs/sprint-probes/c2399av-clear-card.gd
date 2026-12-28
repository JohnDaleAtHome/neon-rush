extends SceneTree
func _init(): call_deferred("run")
func run():
 DirAccess.make_dir_recursive_absolute("/tmp/shots")
 var g=load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(20): await process_frame
 g.options.sound=false; g.options.motion=false
 seed(11); g.rng.seed=11
 g.mode="story"; g.level=0; g.pieces=[]; g.start_level(); g.stop_audio()
 var steps := 0
 while steps < 4000 and not String(g.message.text).contains("CLEARED"):
  if g.hearts<=1: g.hearts=9
  g._process(1.0/60.0)
  steps += 1
  if steps % 15 == 0: await process_frame
 print("steps ", steps, " lines ", g.message.get_line_count())
 print("msg_rect ", g.message.position, " ", g.message.size)
 if "message_back" in g: print("back ", g.message_back.position, " ", g.message_back.size, " vis=", g.message_back.visible)
 var cam = g.get_viewport().get_camera_3d()
 for p in g.story_props:
  if p is Label3D and String(p.text).contains("VIAL"):
   print("vial_screen_y ", cam.unproject_position(p.global_position).y)
 for i in range(6): await process_frame
 await RenderingServer.frame_post_draw
 root.get_texture().get_image().save_png("/tmp/shots/clear-%s.png" % str(int(g.get_viewport().get_visible_rect().size.x)))
 print("saved ", g.get_viewport().get_visible_rect().size)
 quit(0)
