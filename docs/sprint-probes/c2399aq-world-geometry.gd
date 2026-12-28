extends SceneTree
func _init(): call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 await process_frame
 g.options.sound=false
 seed(4242); g.rng.seed=4242
 g.mode="story"; g.level=int(OS.get_environment("GEO_LEVEL")); g.pieces=g.PIECES.slice(0,int(OS.get_environment("GEO_LEVEL"))); g.start_level(); g.stop_audio()
 g.speed=0.0
 for f in range(60):
  if g.hearts<=1: g.hearts=9
  g._process(1.0/60.0); await process_frame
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
 var f=FileAccess.open(OS.get_environment("GEO_OUT"), FileAccess.WRITE)
 for e in entries: f.store_line(e)
 f.close()
 print("GEO2 count=%d hash=%s" % [entries.size(), "\n".join(entries).md5_text()])
 quit(0)
func _key(path: String, t: Transform3D) -> String:
 var o := t.origin
 return "%s|%.3f,%.3f,%.3f|%.3f,%.3f,%.3f" % [path.get_file(), o.x, o.y, o.z, t.basis.get_scale().x, t.basis.get_scale().y, t.basis.get_scale().z]
