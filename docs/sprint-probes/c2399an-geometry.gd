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
   for i in range(mm.instance_count):
    var t: Transform3D = n.transform * mm.get_instance_transform(i)
    entries.append(_key(mm.mesh.resource_path, t))
  elif n is MeshInstance3D and n.mesh != null:
   entries.append(_key(n.mesh.resource_path, n.global_transform))
  elif n is Sprite3D:
   entries.append("sprite|%s|%s" % [n.texture.resource_path.get_file() if n.texture else "", _key("", n.global_transform).split("|",1)[1]])
 entries.sort()
 print("GEO2 count=%d hash=%s" % [entries.size(), "\n".join(entries).md5_text()])
 quit(0)
func _key(path: String, t: Transform3D) -> String:
 var o := t.origin
 return "%s|%.3f,%.3f,%.3f|%.3f,%.3f,%.3f" % [path.get_file(), o.x, o.y, o.z, t.basis.get_scale().x, t.basis.get_scale().y, t.basis.get_scale().z]
