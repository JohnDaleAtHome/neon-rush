extends SceneTree
func _init(): call_deferred("run")
func run():
 var args=OS.get_cmdline_user_args()
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.rng.seed = 104729
 g.mode = "story"; g.level = 5; g.pieces = g.PIECES.duplicate()
 g.options.sound = false
 g.start_level(); g.stop_audio()
 var hidden=0
 if args.size()>1 and args[1]=="hide":
  for pv in g.get_children():
   if pv is Node3D and pv.name=="PalaceVisual" or (pv.get("landscape")!=null):
    pass
  # find palace visual's landscape via scene tree search
  var pal=null
  for c in g.get_children():
   if c.get("landscape")!=null: pal=c
  if pal==null:
   for c in g.find_children("*","Node3D",true,false):
    if c.get("landscape")!=null: pal=c;break
  var land=pal.landscape
  for k in land.get_children():
   if k is MeshInstance3D and k.mesh is BoxMesh and (abs(k.mesh.size.x-0.45)<0.01 or abs(k.mesh.size.x-0.20)<0.01 or abs(k.mesh.size.x-0.56)<0.01 or abs(k.mesh.size.x-0.58)<0.01):
    k.visible=false;hidden+=1
 var dt = 1.0 / 60.0
 for i in range(120): g._process(dt)
 await process_frame
 root.get_viewport().get_texture().get_image().save_png(args[0])
 print("ISO-OK hidden=",hidden)
 quit(0)
