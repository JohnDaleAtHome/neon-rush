extends SceneTree
# C2218 guardian telegraph probe: <png> <warn|bolt> [frames_after]
func _init(): call_deferred("run")
func run():
 var args=OS.get_cmdline_user_args()
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound=false
 g.options.light=false
 g.mode="story"; g.level=5; g.pieces=g.PIECES.duplicate()
 g.start_level(); g.stop_audio()
 g.rng.seed=223
 g.hearts=99; g.spawn_time=9999
 g.lane=0; g.player.position.x=g.LANES[0]
 var want=args[1]
 var hit=-1
 for i in range(600):
  g.spawn_time=9999
  g._process(1.0/60.0)
  if want=="warn" and g.guardian_aim_event=="warning":
   hit=i; break
  if want=="bolt" and g.guardian_aim_event=="released":
   hit=i; break
 if hit>=0:
  var extra=int(args[2]) if args.size()>2 else 0
  for k in range(extra):
   g.spawn_time=9999
   g._process(1.0/60.0)
 await process_frame
 await process_frame
 root.get_viewport().get_texture().get_image().save_png(args[0])
 var bolts=[]
 for e in g.entities:
  if e.get_meta("guardian_aim",false):
   var p3=g.camera.unproject_position(e.global_position)
   bolts.append([snappedf(e.global_position.x,0.01),snappedf(e.global_position.y,0.01),snappedf(e.global_position.z,0.01),roundi(p3.x),roundi(p3.y),e.visible,e.get_child_count()])
 print("C2218 state=%s found=%d event=%s lane=%d bolts=%s draws=%d" % [want, hit, g.guardian_aim_event, g.guardian_aim.target_lane, str(bolts), Performance.get_monitor(Performance.RENDER_TOTAL_DRAW_CALLS_IN_FRAME)])
 quit(0)
