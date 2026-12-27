extends SceneTree
# C2216 Sea readability probe: <png> <maxframes> [kind] [zmin] [zmax]
func _init(): call_deferred("run")
func run():
 var args=OS.get_cmdline_user_args()
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound=false
 g.options.light=false
 g.mode="story"; g.level=3; g.pieces=g.PIECES.duplicate()
 g.start_level(); g.stop_audio()
 g.rng.seed=104729
 var want=args[2] if args.size()>2 else "low"
 var zmin=float(args[3]) if args.size()>3 else -18.0
 var zmax=float(args[4]) if args.size()>4 else -10.0
 var found=-1
 var i=0
 for step in range(int(args[1])):
  g._process(1.0/60.0)
  i=step
  if found<0:
   for e in g.entities:
    if e.get_meta("kind","")==want and e.position.z<zmax and e.position.z>zmin:
     found=step; break
  if found>=0 and step>=found: break
 var near=[]
 for e in g.entities:
  if e.position.z>-40.0: near.append([e.get_meta("kind",""),snappedf(e.position.x,0.01),snappedf(e.position.z,0.01)])
 await process_frame
 await process_frame
 root.get_viewport().get_texture().get_image().save_png(args[0])
 print("C2216 frames=%d found=%s dist=%.1f near=%s draws=%d" % [i, str(found), g.distance, str(near), Performance.get_monitor(Performance.RENDER_TOTAL_DRAW_CALLS_IN_FRAME)])
 quit(0)
