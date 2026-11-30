extends SceneTree
var found={}
func _init():call_deferred("run")
func inspect(n):
 if n is MeshInstance3D and n.mesh:
  for i in range(n.mesh.get_surface_count()):
   var mat=n.mesh.surface_get_material(i)
   if mat:found[String(mat.resource_name)]=true
   if mat and String(mat.resource_name)=="Bunny_Main":
    var shell=mat.next_pass
    var count=0
    while shell:
     assert(shell is ShaderMaterial)
     assert(shell.shader.resource_path.ends_with("mochi_fur_shell.gdshader"))
     count+=1
     assert(count<=1)
     shell=shell.next_pass
    assert(count==1)
   var a=n.mesh.surface_get_arrays(i)
   var v=a[Mesh.ARRAY_VERTEX]
   for p in v:assert(p.is_finite())
   if a[Mesh.ARRAY_BONES]!=null:
    assert(a[Mesh.ARRAY_BONES].size()==v.size()*4)
    assert(a[Mesh.ARRAY_WEIGHTS].size()==v.size()*4)
 for c in n.get_children():inspect(c)
func run():
 var m=MochiVisual.create()
 assert(m!=null)
 root.add_child(m)
 inspect(m)
 for name in ["Bunny_Main","Bunny_Secondary","Eye_White","Eye_Black","Nose_Pink","Mouth_Dark","Belly_Fur","Bunny_Jacket","Neon_Trim","Pendant_Glow","Neon_Magenta","Jacket_Stitch","Scarf_Navy"]:
  assert(found.has(name))
 # W12: the concept ear-flow modifier is attached and sweeps every ear bone
 # toward the flowing concept silhouette when the skeleton is modified.
 var skel
 var stack=[m]
 while stack:
  var n=stack.pop_back()
  if n is Skeleton3D:skel=n
  stack.append_array(n.get_children())
 assert(skel!=null)
 var flow=skel.get_node_or_null("MochiEarFlow")
 assert(flow!=null and flow.active)
 var ap
 stack=[m]
 while stack:
  var n=stack.pop_back()
  if n is AnimationPlayer:ap=n
  stack.append_array(n.get_children())
 ap.play("CharacterArmature|Idle")
 for i in range(20):await process_frame
 var bones=["Ear1.L","Ear2.L","Ear3.L","Ear1.R","Ear2.R","Ear3.R"]
 var before={}
 for bone in bones:
  var idx=skel.find_bone(bone)
  assert(idx>=0)
  before[bone]=skel.get_bone_global_pose(idx).basis.y.z
 flow._process_modification()
 # Ear1/Ear2 move a little; Ear3 accumulates the staged sweep into a clear
 # backward swing (basis_y.z flips well below its rest value).
 for bone in bones:
  var after=skel.get_bone_global_pose(skel.find_bone(bone)).basis.y.z
  assert(after<before[bone])
 for bone in ["Ear3.L","Ear3.R"]:
  var after=skel.get_bone_global_pose(skel.find_bone(bone)).basis.y.z
  assert(after<before[bone]-0.5)
 m.queue_free()
 await process_frame
 print("PASS Mochi concept-cleanup materials, finite vertices, skinning arrays and ear flow")
 quit()
