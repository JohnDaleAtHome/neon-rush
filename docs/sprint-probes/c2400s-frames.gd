extends SceneTree
func _init(): call_deferred("run")
func run():
 var scene=load("res://scenes/main.tscn")
 var t0=Time.get_ticks_msec()
 var g=scene.instantiate(); root.add_child(g)
 var t1=Time.get_ticks_msec()
 var marks=[]
 var prev=t1
 for i in range(10):
  await process_frame
  var now=Time.get_ticks_msec()
  marks.append(now-prev); prev=now
 print("ready=%d ms  first_frame=%d ms  frames=%s  all_bound_at_frame=%d" % [t1-t0, marks[0], str(marks), (g.bound_visuals.size() if "bound_visuals" in g else -1)])
 print("static_mem_MB=%.1f nodes=%d meshes=%d" % [Performance.get_monitor(Performance.MEMORY_STATIC)/1048576.0, int(Performance.get_monitor(Performance.OBJECT_NODE_COUNT)), _meshes(g)])
 quit(0)
func _meshes(g):
 var n=0; var st=[g]
 while st.size()>0:
  var x=st.pop_back()
  for y in x.get_children(): st.append(y)
  if x is MeshInstance3D: n+=1
 return n
