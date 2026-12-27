extends SceneTree
# C2231 probe: the same hazard cue in the player's lane and one lane over, at
# the same depth - the in-lane word should read a step larger.
func _init(): call_deferred("run")
func run():
 var args=OS.get_cmdline_user_args()
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false); g.options.sound=false
 g.mode="story"; g.level=0; g.pieces=[]
 g.start_level(); g.stop_audio(); g.spawn_time=9999.0
 for i in range(96): g._process(1.0/60.0)
 g.running = true
 for size in [Vector2i(320,568), Vector2i(844,390)]:
  root.size = size
  for i in range(6): await process_frame
  for setup in [[0,0],[0,1],[1,0]]:
   g.lane = setup[0]
   for h in g.entities.duplicate():
    if is_instance_valid(h): h.queue_free()
   g.entities.clear()
   var hz=g.box(Vector3(1.4,0.8,1.2),Vector3(g.LANES[setup[1]],0.4,-9.0),Color.WHITE)
   g.decorate_hazard(hz,"low"); g.add_cue(hz,"low")
   hz.set_meta("kind","low"); hz.set_meta("lane",setup[1])
   g.entities.append(hz)
   g.refresh_hazard_cues()
   var c: Label3D = hz.get_meta("action_cue")
   print("CUE %dx%d player_lane=%d hazard_lane=%d scale=%.3f" % [size.x,size.y,setup[0],setup[1],c.scale.x])
   if args.size() > 0 and size.x == 320 and setup[0] == 0 and setup[1] == 0:
    await process_frame
    root.get_viewport().get_texture().get_image().save_png("%s-inlane.png" % args[0])
   if args.size() > 0 and size.x == 320 and setup[0] == 0 and setup[1] == 1:
    await process_frame
    root.get_viewport().get_texture().get_image().save_png("%s-otherlane.png" % args[0])
 for h in g.entities.duplicate():
  if is_instance_valid(h): h.queue_free()
 g.entities.clear()
 quit(0)
