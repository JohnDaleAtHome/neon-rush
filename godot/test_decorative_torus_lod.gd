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
  assert(g.scene_props.size()==30)
  var triangles=0
  for i in range(30):
   var p=g.scene_props[i]
   assert(p.mesh is TorusMesh)
   assert(p.mesh.rings==24 and p.mesh.ring_segments==12)
   var side=-1 if i%2==0 else 1
   assert(is_equal_approx(p.position.x,side*(5.2+(i%3)*1.6)))
   assert(is_equal_approx(p.position.z,-i*4.5-8))
   var expected=(0.6+(i%3)*0.3) if level==1 else 0.85
   assert(is_equal_approx(p.mesh.outer_radius,expected))
   assert(is_equal_approx(p.mesh.inner_radius,expected*0.65 if level==1 else 0.7))
   var arrays=p.mesh.surface_get_arrays(0)
   triangles+=arrays[Mesh.ARRAY_INDEX].size()/3
  assert(triangles==17280)
  g.options.light=true;g.apply_world(level);await process_frame;await process_frame
  assert(g.scene_props.size()==0)
  g.options.light=false
 print("PASS decorative torus LOD exact dimensions/positions,30props,17280triangles perworld,Light cleanup")
 quit()
