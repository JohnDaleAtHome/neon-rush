extends RefCounted
# Original engine-authored falling star for the Guardian finale.
# Pure geometry and emissive materials; no external art, no network resource.
# A warm four-point star: two crossed flattened diamonds with a bright core,
# echoing the moon motif's amber against the night.

static func _shade(albedo: Color, glow: Color, energy: float) -> StandardMaterial3D:
 var m=StandardMaterial3D.new()
 m.albedo_color=albedo
 m.emission_enabled=true
 m.emission=glow
 m.emission_energy_multiplier=energy
 m.roughness=0.9
 return m

static func build(hazard: MeshInstance3D):
 hazard.mesh=null
 hazard.rotation=Vector3.ZERO
 var core=MeshInstance3D.new()
 var core_mesh=SphereMesh.new()
 core_mesh.radial_segments=8
 core_mesh.rings=4
 core.mesh=core_mesh
 core.scale=Vector3.ONE*0.22
 core.material_override=_shade(Color("ffe4b8"),Color("ffd98a"),2.4)
 core.name="StarCore"
 hazard.add_child(core)
 for roll in [0,90]:
  var point=MeshInstance3D.new()
  var point_mesh=BoxMesh.new()
  point_mesh.size=Vector3(0.12,0.62,0.12)
  point.mesh=point_mesh
  point.rotation_degrees.x=45
  point.rotation_degrees.z=roll
  point.material_override=_shade(Color("ffb347"),Color("ffb347"),1.8)
  point.name="StarPoint"
  hazard.add_child(point)
 # Short ink-violet tail so the fall reads as a streak, not a floating gem.
 var tail=MeshInstance3D.new()
 var tail_mesh=BoxMesh.new()
 tail_mesh.size=Vector3(0.08,0.4,0.08)
 tail.mesh=tail_mesh
 tail.position=Vector3(0,0.45,-0.35)
 tail.rotation_degrees.x=-38
 tail.material_override=_shade(Color("2a1745"),Color("8a3fd6"),0.9)
 tail.name="StarTail"
 hazard.add_child(tail)
