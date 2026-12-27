extends RefCounted
# Original engine-authored shadow bolt for the Guardian's aimed hazard.
# Pure geometry and emissive materials; no external art, no network resource.
# The bolt echoes the guardian's dark core, eclipse rim and warm mask eyes so
# the aimed attack reads as the same lunar darkness, not a generic log.
# Visual only: the caller keeps the low-hazard envelope, lane, metas and JUMP cue.
# C2218: brighter eclipse rim, a glowing lane mark under the bolt and hotter mask
# eyes, so the incoming aimed bolt reads at 844x390 and 320x568. The ink-dark core,
# the rim's eclipse colour and the 1.4 x 0.8 x 1.2 envelope are unchanged.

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
 rim_mesh.inner_radius=0.26
 rim_mesh.outer_radius=0.40
 rim_mesh.ring_segments=16
 rim_mesh.rings=8
 rim.mesh=rim_mesh
 rim.material_override=_shade(Color("2a1745"),Color("8a3fd6"),3.0)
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
  eye.material_override=_shade(Color("ffb347"),Color("ffb347"),2.6)
  eye.name="BoltEye"
  hazard.add_child(eye)
 # C2218: a flat glowing mark on the ground under the bolt. At distance the
 # upright rim is a few pixels wide, and this is what tells the player which
 # lane the bolt is coming down, matching the warning strip's lane.
 var mark=MeshInstance3D.new()
 var mark_mesh=TorusMesh.new()
 mark_mesh.inner_radius=0.32
 mark_mesh.outer_radius=0.62
 mark_mesh.rings=8
 mark_mesh.ring_segments=20
 mark.mesh=mark_mesh
 mark.position=Vector3(0,-0.355,0)
 mark.scale=Vector3(1,0.12,0.85)
 mark.material_override=_shade(Color("d9c8ff"),Color("c9b2ff"),2.2)
 mark.name="BoltMark"
 hazard.add_child(mark)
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
