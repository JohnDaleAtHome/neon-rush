extends SceneTree
func _init():call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate();root.add_child(g);await process_frame;g.set_process(false)
 for level in [1,3]:
  g.apply_world(level);await process_frame;await process_frame
  if level == 3:
   # C2399ap: the Storm Sea rings draw as one multi-mesh, so the same exact
   # dimensions, positions and triangle total are checked on its instances.
   assert(g.scene_props.is_empty())
   assert(g.batched_props.size()==1)
   var b=g.batched_props[0]
   assert(String(b.kind)=="sea_ring")
   assert(b.multimesh.instance_count==30)
   var torus: TorusMesh = b.multimesh.mesh
   assert(torus is TorusMesh and torus.rings==24 and torus.ring_segments==12)
   assert(is_equal_approx(torus.outer_radius,0.85) and is_equal_approx(torus.inner_radius,0.7))
   assert(torus.surface_get_arrays(0)[Mesh.ARRAY_INDEX].size()/3*30==17280)
   for i in range(30):
    var side=-1 if i%2==0 else 1
    assert(is_equal_approx(b.base_x[i],side*(5.2+(i%3)*1.6)))
    assert(is_equal_approx(b.base_z[i],-i*4.5-8))
   g.options.light=true;g.apply_world(level);await process_frame;await process_frame
   assert(g.scene_props.is_empty() and g.batched_props.is_empty())
   g.options.light=false
   continue
  # C2399aq: the Dunes' craters draw as three multi-meshes, one per radius.
  assert(g.scene_props.is_empty())
  assert(g.batched_props.size()==3)
  var triangles=0
  var spots=[]
  for b in g.batched_props:
   assert(String(b.kind)=="dune_crater")
   var torus: TorusMesh = b.multimesh.mesh
   assert(torus is TorusMesh)
   assert(torus.rings==24 and torus.ring_segments==12)
   assert(is_equal_approx(torus.inner_radius,torus.outer_radius*0.65))
   assert(b.multimesh.instance_count==10)
   triangles+=torus.surface_get_arrays(0)[Mesh.ARRAY_INDEX].size()/3*b.multimesh.instance_count
   for i in range(b.multimesh.instance_count):
    spots.append([b.base_x[i],b.base_z[i]])
  assert(triangles==17280)
  assert(spots.size()==30)
  for i in range(30):
   var side=-1 if i%2==0 else 1
   var want_x=side*(5.2+(i%3)*1.6)
   var want_z=-i*4.5-8
   var found=false
   for spot in spots:
    if is_equal_approx(spot[0],want_x) and is_equal_approx(spot[1],want_z): found=true
   assert(found)
  g.options.light=true;g.apply_world(level);await process_frame;await process_frame
  assert(g.scene_props.size()==0)
  g.options.light=false
 print("PASS decorative torus LOD exact dimensions/positions,30props,17280triangles perworld,Light cleanup")
 quit()
