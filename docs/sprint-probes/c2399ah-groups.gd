extends SceneTree
func _init(): call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(20): await process_frame
 g.options.sound=false; g.options.motion=false
 seed(71); g.rng.seed=71
 g.mode="story"; g.level=0; g.pieces=[]; g.start_level(); g.stop_audio()
 for f in range(150):
  if g.hearts<=1: g.hearts=9
  g._process(1.0/60.0); await process_frame
 var groups={}
 var st=[g]
 while st.size()>0:
  var n=st.pop_back()
  for c in n.get_children(): st.append(c)
  if n is MeshInstance3D and n.is_visible_in_tree():
   var mesh_id = n.mesh.get_instance_id() if n.mesh else 0
   var mat = n.material_override
   var mat_key = "%s|%s" % [mat.get_class() if mat else "none", str(mat.albedo_color) if mat and "albedo_color" in mat else (mat.resource_name if mat else "")]
   var k = "%s :: %s" % [String(n.mesh.resource_path) if n.mesh and n.mesh.resource_path!="" else "proc:%d" % (n.mesh.get_surface_count() if n.mesh else 0), mat_key]
   var d=groups.get(k,{"n":0,"same_mesh":mesh_id,"mixed":false})
   d.n+=1
   if d.same_mesh!=mesh_id: d.mixed=true
   groups[k]=d
 var arr=[]
 for k in groups: arr.append([groups[k].n, k, groups[k].mixed])
 arr.sort(); arr.reverse()
 print("visible=", arr.reduce(func(a,b): return a+b[0],0), " groups=", arr.size(), " draws=", int(Performance.get_monitor(Performance.RENDER_TOTAL_DRAW_CALLS_IN_FRAME)))
 for i in range(mini(14,arr.size())): print("%3d mixed=%s  %s" % [arr[i][0], str(arr[i][2]), arr[i][1].substr(0,90)])
 quit(0)
