extends SceneTree
func _init(): call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.light=false
 g.apply_world(0)
 assert(g.meadow_visual.active)
 assert(g.meadow_visual.rolling_banks.size()==2)
 assert(g.meadow_visual.horizon_layers.size()==22)
 for hill in g.meadow_visual.horizon_layers:
  assert(hill.position.is_finite() and hill.scale.is_finite())
  assert(hill.position.z< -80.0)
 assert(g.env_world.environment.sky.sky_material.shader.resource_path.ends_with("meadow_sky.gdshader"))
 for x in [-53.8,-24.0,-3.8,3.8,24.0,53.8]:
  assert(absf(g.meadow_visual._bank_height(x,-144.0)+0.14)<0.001)
 for bank in g.meadow_visual.rolling_banks:
  var verts=bank.mesh.surface_get_arrays(0)[Mesh.ARRAY_VERTEX]
  var min_y=100.0
  var max_y=-100.0
  for v in verts:
   assert(absf(v.x)>=3.7999)
   min_y=minf(min_y,v.y)
   max_y=maxf(max_y,v.y)
  assert(max_y-min_y>1.0)
 for side in g.side_planes:assert(not side.visible)
 assert(is_equal_approx(g.world_sun.light_energy,0.85))
 assert(g.animation_names.size()==14)
 assert(is_equal_approx(g.env_world.environment.fog_sky_affect,0.0))
 var chip=g.hud.get_theme_stylebox("normal")
 assert(chip is StyleBoxFlat and chip.border_width_left==2)
 assert(chip.bg_color.a<0.8)
 for moon in g.moons:assert(moon.material_override.shader.resource_path.ends_with("meadow_moon.gdshader"))
 # C2399ah: the 34 flower clumps draw as three multi-meshes (one per clump mesh),
 # so they left scene_props. Everything this test checked about them is checked
 # against the instances below instead.
 var flower_batches: Array = []
 var stone_batches: Array = []
 var osmanthus_batches: Array = []
 for b in g.batched_props:
  if not is_instance_valid(b) or b.multimesh == null: continue
  if String(b.kind)=="stone": stone_batches.append(b)
  elif String(b.kind)=="osmanthus": osmanthus_batches.append(b)
  elif String(b.kind)=="flower": flower_batches.append(b)
 var flower_instances := 0
 for b in flower_batches: flower_instances += b.multimesh.instance_count
 assert(flower_batches.size()==3)
 assert(flower_instances==34)
 assert(stone_batches.size()==1)
 assert(stone_batches[0].multimesh.instance_count==8)
 assert(osmanthus_batches.size()==1)
 assert(osmanthus_batches[0].multimesh.instance_count==12)
 assert(g.scene_props.size()==75) # W18: 149 before C2399ah moved the 34 clumps, C2399ai the 8 stones, C2399ak the 12 blossoms
 assert(g.moons[0].scale.is_equal_approx(Vector3.ONE*0.88))
 assert(g.moons[1].scale.is_equal_approx(Vector3.ONE*0.42))
 assert(g.moons[2].scale.is_equal_approx(Vector3.ONE*0.28))
 # Grouping remains periodic through the shared 145-unit scenery wrap.
 var initial=[]
 for prop in g.scene_props:initial.append(prop.position)
 var initial_flower_z: Array = []
 for b in flower_batches:
  var zs := []
  for i in range(b.multimesh.instance_count): zs.append(b.base_z[i])
  initial_flower_z.append(zs)
 for cycle in range(6):
  for prop in g.scene_props:
   prop.position.z+=72.5
   if prop.position.z>10.0:prop.position.z-=145.0
  for b in flower_batches: b.advance(72.5)
  g.meadow_visual._process(0.0)
  for prop in g.scene_props:
   assert(prop.position.is_finite())
   assert(prop.position.z<=10.0 and prop.position.z>=-135.001)
  # The suite runs headless, where a MultiMesh cannot be read back, so the
  # checks read the per-instance data the batch pushes to it.
  for b in flower_batches:
   assert(b.multimesh.instance_count==b.base_z.size())
   for i in range(b.multimesh.instance_count):
    assert(is_finite(b.base_z[i]))
    assert(b.base_z[i]<=10.0 and b.base_z[i]>=-135.001)
 for i in range(g.scene_props.size()):
  assert(is_equal_approx(g.scene_props[i].position.z,initial[i].z))
 for k in range(flower_batches.size()):
  var b: MultiMeshInstance3D = flower_batches[k]
  for i in range(b.multimesh.instance_count):
   assert(is_equal_approx(b.base_z[i], initial_flower_z[k][i]))
 var flower_vertices=0
 for b in flower_batches:
  assert(b.multimesh.mesh is ArrayMesh)
  var arr=b.multimesh.mesh.surface_get_arrays(0)
  assert(arr[Mesh.ARRAY_VERTEX].size()>500)
  assert(arr[Mesh.ARRAY_COLOR].size()==arr[Mesh.ARRAY_VERTEX].size())
  for v in arr[Mesh.ARRAY_VERTEX]: assert(v.is_finite())
  # Same total the node version measured: every clump's geometry, instance by instance.
  flower_vertices+=arr[Mesh.ARRAY_VERTEX].size()*b.multimesh.instance_count
  for i in range(b.multimesh.instance_count):
   assert(absf(b.base_x[i])>4.8)
 assert(flower_vertices<180000)
 for prop in g.scene_props:
  if prop.has_meta("bank_clearance"):
   prop.position.z = -110.0
 for b in flower_batches:
  for i in range(b.multimesh.instance_count):
   b.base_z[i] = -110.0
  b.advance(0.0)
 g.meadow_visual._process(0.0)
 for prop in g.scene_props:
  if prop.has_meta("bank_clearance"):
   assert(absf(prop.position.y-float(prop.get_meta("bank_clearance"))-g.meadow_visual._bank_height(prop.position.x,prop.position.z))<0.001)
 for b in flower_batches:
  for i in range(b.multimesh.instance_count):
   assert(absf(b.base_y[i] - b.clearance[i] - g.meadow_visual._bank_height(b.base_x[i], b.base_z[i]))<0.001)
 var fern_vertices=0
 for i in range(0,48): # C2399ah: the 34 clumps left scene_props, so the ferns start at 0
  var fern=g.scene_props[i]
  assert(fern.material_override is ShaderMaterial)
  var arr=fern.mesh.surface_get_arrays(0)
  assert(arr[Mesh.ARRAY_VERTEX].size()==2376)
  assert(arr[Mesh.ARRAY_COLOR].size()==2376)
  fern_vertices+=arr[Mesh.ARRAY_VERTEX].size()
  for k in range(1080,2376):assert(absf(fern.position.x+arr[Mesh.ARRAY_VERTEX][k].x*fern.scale.x)>=4.2499)
  for v in arr[Mesh.ARRAY_VERTEX]:assert(v.is_finite())
 assert(fern_vertices==114048)
 var canopy=g.meadow_visual._canopy_mesh(1.2,46)
 var canopy_vertices=canopy.surface_get_arrays(0)[Mesh.ARRAY_VERTEX]
 assert(canopy_vertices.size()==576)
 for v in canopy_vertices:assert(v.is_finite() and v.length()<1.5)
 var original_props=g.scene_props.duplicate()
 g.options.light=true
 g.apply_options()
 assert(not g.meadow_visual.active)
 for i in range(3):assert(g.moons[i].scale.is_equal_approx(Vector3.ONE*[.88,.42,.28][i]))
 for moon in g.moons:assert(moon.material_override.shader.resource_path.ends_with("meadow_moon.gdshader"))
 for side in g.side_planes:assert(side.visible)
 assert(is_equal_approx(g.world_sun.light_energy,.85))
 assert(not g.meadow_visual.horizon_root.visible)
 assert(not g.meadow_visual.shadow.visible)
 assert(g.scene_props.is_empty())
 assert(g.batched_props.is_empty())
 await process_frame
 for p in original_props: assert(not is_instance_valid(p))
 g.options.light=false
 g.apply_options()
 assert(g.meadow_visual.active)
 assert(g.scene_props.size()==75) # W18: 149 before C2399ah, C2399ai and C2399ak
 assert(g.batched_props.size()==8) # three flower batches, the stones, the osmanthus blossoms and the two lantern groups
 assert(g.meadow_visual.horizon_root.visible)
 g.apply_world(1)
 assert(not g.meadow_visual.active)
 assert(not g.meadow_visual.horizon_root.visible)
 assert(g.scene_props.is_empty()) # C2399aq: the Dunes' craters draw as three multi-meshes
 assert(g.batched_props.size()==3)
 for moon in g.moons:assert(moon.material_override.shader.resource_path=="res://scripts/moon.gdshader")
 g.apply_world(-1)
 assert(not g.meadow_visual.active)
 assert(g.scene_props.is_empty())
 g.apply_world(0)
 assert(g.meadow_visual.active)
 assert(g.scene_props.size()==75) # W18: 149 before C2399ah, C2399ai and C2399ak moved the 34 flower clumps into multi-meshes
 assert(g.batched_props.size()==8) # three flower batches, the stones, the osmanthus blossoms and the two lantern groups
 var popup=g.popup_frame("TEST")
 NeonHudTheme.style_popup(popup)
 var frame=popup.get_parent().get_parent()
 assert(frame is PanelContainer)
 assert(is_equal_approx(frame.get_theme_stylebox("panel").bg_color.a,1.0))
 print("PASS Meadow light-toggle cleanup/restoration, theme transitions and opaque HUD popup")
 g.queue_free()
 await process_frame
 quit()
