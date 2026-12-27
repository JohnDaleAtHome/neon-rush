extends SceneTree
# C2223 probe: <png> <in|out> [frames_after] - the aimed lane's paint while
# Mochi stands inside it versus a lane away from it.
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
 var hit=-1
 for i in range(600):
  g.spawn_time=9999
  g._process(1.0/60.0)
  if g.guardian_aim_event=="warning":
   hit=i; break
 var aimed=g.guardian_aim.target_lane
 if hit>=0:
  var want=args[1]
  var stand=aimed
  if want=="out": stand=(aimed+1)%3
  g.lane=stand; g.player.position.x=g.LANES[stand]
  var extra=int(args[2]) if args.size()>2 else 4
  for k in range(extra):
   g.spawn_time=9999
   g._process(1.0/60.0)
 await process_frame
 await process_frame
 root.get_viewport().get_texture().get_image().save_png(args[0])
 var fill=-1.0
 var rails=[]
 if g.bolt_warn_strip!=null and is_instance_valid(g.bolt_warn_strip):
  fill=snappedf(g.bolt_warn_strip.material_override.albedo_color.a,0.001)
  for c in g.bolt_warn_strip.get_children():
   if c is MeshInstance3D: rails.append(snappedf(c.material_override.albedo_color.a,0.001))
 print("C2223 mode=%s aimed=%d stand=%d fill=%s rails=%s draws=%d" % [args[1], aimed, g.lane, str(fill), str(rails), Performance.get_monitor(Performance.RENDER_TOTAL_DRAW_CALLS_IN_FRAME)])
 quit(0)
