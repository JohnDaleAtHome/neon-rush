extends RefCounted
# Original engine-authored shadow bolt for the Guardian's aimed hazard.
# Pure geometry and emissive materials; no external art, no network resource.
# The bolt echoes the guardian's dark core, eclipse rim and warm mask eyes so
# the aimed attack reads as the same lunar darkness, not a generic log.
# Visual only: the caller keeps the low-hazard envelope, lane, metas and JUMP cue.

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
 # Flattened ink-dark core inside the existing low envelope (1.4 x 0.8 x 1.2).
 var core=MeshInstance3D.new()
 var core_mesh=SphereMesh.new()
 core_mesh.radial_segments=12
 core_mesh.rings=6
 core.mesh=core_mesh
 core.scale=Vector3(0.7,0.36,0.56)
 core.material_override=_shade(Color("171029"),Color("3d2a6e"),0.8)
 core.name="BoltCore"
 hazard.add_child(core)
 # Upright eclipse rim, purple like the closed shield window.
 var rim=MeshInstance3D.new()
 var rim_mesh=TorusMesh.new()
 rim_mesh.inner_radius=0.28
 rim_mesh.outer_radius=0.38
 rim_mesh.ring_segments=16
 rim_mesh.rings=8
 rim.mesh=rim_mesh
 rim.material_override=_shade(Color("2a1745"),Color("8a3fd6"),1.6)
 rim.name="BoltRim"
 hazard.add_child(rim)
 # Warm amber eyes facing the runner, echoing the guardian mask.
 for side in [-1,1]:
  var eye=MeshInstance3D.new()
  var eye_mesh=SphereMesh.new()
  eye_mesh.radial_segments=8
  eye_mesh.rings=4
  eye.mesh=eye_mesh
  eye.scale=Vector3.ONE*0.14
  eye.position=Vector3(side*0.16,0.08,0.5)
  eye.material_override=_shade(Color("ffb347"),Color("ffb347"),2.0)
  eye.name="BoltEye"
  hazard.add_child(eye)
 # Two trailing ink wisps behind the core for motion.
 for side in [-1,1]:
  var wisp=MeshInstance3D.new()
  var wisp_mesh=BoxMesh.new()
  wisp_mesh.size=Vector3(0.1,0.16,0.5)
  wisp.mesh=wisp_mesh
  wisp.position=Vector3(side*0.26,0.05,-0.42)
  wisp.rotation_degrees.y=side*18
  wisp.material_override=_shade(Color("120c22"),Color("241444"),0.6)
  wisp.name="BoltWisp"
  hazard.add_child(wisp)
