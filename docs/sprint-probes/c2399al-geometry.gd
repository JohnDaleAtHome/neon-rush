extends SceneTree
func _init(): call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 await process_frame
 g.options.light=false
 g.apply_world(0)
 var entries=[]
 var st=[g]
 while st.size()>0:
  var n=st.pop_back()
  for c in n.get_children(): st.append(c)
  if n is MultiMeshInstance3D and n.multimesh != null:
   var mm: MultiMesh = n.multimesh
   var base: Transform3D = n.transform
   for i in range(mm.instance_count):
    entries.append("%s|%s" % [mm.mesh.resource_path.get_file(), var_to_str(base * mm.get_instance_transform(i))])
  elif n is MeshInstance3D and n.mesh != null:
   entries.append("%s|%s" % [n.mesh.resource_path.get_file(), var_to_str(n.global_transform)])
 entries.sort()
 var f=FileAccess.open(OS.get_environment("GEO_OUT"), FileAccess.WRITE)
 for e in entries: f.store_line(e)
 f.close()
 print("GEO count=%d hash=%s" % [entries.size(), "\n".join(entries).md5_text()])
 quit(0)
