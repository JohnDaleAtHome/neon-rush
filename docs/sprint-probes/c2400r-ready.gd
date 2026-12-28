extends SceneTree
func _init(): call_deferred("run")
func count(g):
 var n=0; var t=0; var stack=[g]
 while stack.size()>0:
  var x=stack.pop_back()
  for c in x.get_children(): stack.append(c)
  if x is MeshInstance3D: n+=1
 return n
func run():
 var g=load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(3): await process_frame
 print("after ready, before level: meshes=",count(g)," static_mem_MB=%.1f" % (Performance.get_monitor(Performance.MEMORY_STATIC)/1048576.0))
 g.options.sound=false; g.options.motion=false
 g.mode="story"; g.level=0; g.pieces=[]; g.start_level(); g.stop_audio()
 for f in range(60): await process_frame
 print("after L0 start: meshes=",count(g)," static_mem_MB=%.1f" % (Performance.get_monitor(Performance.MEMORY_STATIC)/1048576.0))
 quit(0)
