extends SceneTree
func _init():call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate();root.add_child(g);await process_frame;g.set_process(false)
 g.apply_world(5);await process_frame;await process_frame
 # C2399ao: the thirty columns and sixty caps draw as two multi-meshes, so only
 # the thirty lanterns remain as nodes here.
 assert(g.scene_props.size()==30)
 var columns:=0
 var caps:=0
 for b in g.batched_props:
  if String(b.kind)=="palace_column": columns+=b.multimesh.instance_count
  elif String(b.kind)=="palace_cap": caps+=b.multimesh.instance_count
 assert(columns==30)
 assert(caps==60)
 # C2399ar: the thirty lantern globes draw as one multi-mesh; each glow hangs
 # off an anchor node at the same point, so both are checked here.
 var globes=0
 for b in g.batched_props:
  if String(b.kind)!="palace_lantern": continue
  var s: SphereMesh = b.multimesh.mesh
  assert(s is SphereMesh and s.radial_segments==24 and s.rings==12)
  assert(is_equal_approx(s.radius,0.38) and is_equal_approx(s.height,0.70))
  assert(b.material_override.emission_enabled)
  for i in range(b.base_z.size()): assert(is_equal_approx(b.base_y[i],3.4))
  globes=b.multimesh.instance_count
 assert(globes==30)
 var glow_anchors=0
 for p in g.scene_props:
  if p is Node3D and p.get_child_count()==1 and p.get_child(0) is Sprite3D:
   assert(is_equal_approx(p.position.y,3.4))
   glow_anchors+=1
 assert(glow_anchors==30)
 g.options.light=true;g.apply_world(5);await process_frame;await process_frame;assert(g.scene_props.is_empty() and g.batched_props.is_empty())
 g.options.light=false;g.apply_world(5);await process_frame;await process_frame;assert(g.scene_props.size()==30 and g.batched_props.size()==3)
 g.apply_world(3);await process_frame;await process_frame;assert(g.scene_props.is_empty() and g.batched_props.size()==1) # C2399ap: Sea rings draw as one multi-mesh
 print("PASS Palace30lanterns,exactsize/glow/height,tessellation,Lightrestore/worldcleanup")
 quit()
