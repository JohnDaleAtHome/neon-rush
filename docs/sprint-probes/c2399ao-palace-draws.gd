extends SceneTree
func _init(): call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(20): await process_frame
 g.options.sound=false; g.options.motion=false
 seed(4242); g.rng.seed=4242
 g.mode="story"; g.level=5; g.pieces=g.PIECES.slice(0,5); g.start_level(); g.stop_audio()
 for f in range(120):
  if g.hearts<=1: g.hearts=9
  g._process(1.0/60.0); await process_frame
 var by_mesh={}
 var sprites=0
 var st=[g]
 while st.size()>0:
  var n=st.pop_back()
  for c in n.get_children(): st.append(c)
  if n is MeshInstance3D and n.is_visible_in_tree():
   var k = n.mesh.resource_path.get_file() if n.mesh and n.mesh.resource_path!="" else "proc_%s_%d" % [n.mesh.get_class() if n.mesh else "none", n.mesh.get_surface_count() if n.mesh else 0]
   by_mesh[k]=by_mesh.get(k,0)+1
  elif n is Sprite3D and n.is_visible_in_tree(): sprites+=1
 print("draws=", int(Performance.get_monitor(Performance.RENDER_TOTAL_DRAW_CALLS_IN_FRAME)), " sprites=", sprites)
 var arr=[]
 for k in by_mesh: arr.append([by_mesh[k],k])
 arr.sort(); arr.reverse()
 for i in range(mini(10,arr.size())): print("%3d  %s" % [arr[i][0], arr[i][1]])
 quit(0)
