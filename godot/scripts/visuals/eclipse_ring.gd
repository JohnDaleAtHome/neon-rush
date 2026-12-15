extends RefCounted
# Original engine-authored eclipse ring for the Guardian's all-lane attack.
# Pure geometry and emissive materials; no external art, no network resource.
# A low shadow bar spans all three lanes under a great upright eclipse ring:
# the bar is what the runner jumps, the ring and eclipsed moon above it make
# the attack read as the same lunar darkness as the Guardian and its bolt.
# Visual only: the caller owns the hit window, judgment and JUMP cue.

static func _shade(albedo: Color, glow: Color, energy: float) -> StandardMaterial3D:
 var m=StandardMaterial3D.new()
 m.albedo_color=albedo
 m.emission_enabled=true
 m.emission=glow
 m.emission_energy_multiplier=energy
 m.roughness=0.9
 return m

static func build(hazard: MeshInstance3D, jump_glow := Color("ffbd63")):
 hazard.mesh=null
 hazard.rotation=Vector3.ZERO
 # Low shadow bar across every lane; the part the runner must jump.
 var bar=MeshInstance3D.new()
 var bar_mesh=BoxMesh.new()
 bar_mesh.size=Vector3(6.8,0.55,0.55)
 bar.mesh=bar_mesh
 bar.position=Vector3(0,0.05,0)
 bar.material_override=_shade(Color("171029"),Color("3d2a6e"),0.9)
 bar.name="RingBar"
 hazard.add_child(bar)
 # Amber inlay along the bar's top edge: a crafted fitting, not a flat slab.
 var inlay=MeshInstance3D.new()
 var inlay_mesh=BoxMesh.new()
 inlay_mesh.size=Vector3(6.8,0.09,0.6)
 inlay.mesh=inlay_mesh
 inlay.position=Vector3(0,0.36,0)
 inlay.material_override=_shade(Color("7a3b18"),jump_glow,1.1)
 inlay.name="RingInlay"
 hazard.add_child(inlay)
 # Great upright eclipse ring rising from the bar, purple like the closed shield.
 var torus=MeshInstance3D.new()
 var torus_mesh=TorusMesh.new()
 torus_mesh.inner_radius=2.3
 torus_mesh.outer_radius=2.75
 torus_mesh.ring_segments=40
 torus_mesh.rings=14
 torus.mesh=torus_mesh
 torus.position=Vector3(0,2.9,0)
 torus.rotation_degrees.x=90
 torus.material_override=_shade(Color("2a1745"),Color("8a3fd6"),1.1)
 torus.name="RingTorus"
 hazard.add_child(torus)
 # Eclipsed moon inside the ring's upper arc: warm disc behind dark shadow.
 var glow=MeshInstance3D.new()
 var glow_mesh=SphereMesh.new()
 glow_mesh.radial_segments=12
 glow_mesh.rings=6
 glow.mesh=glow_mesh
 glow.scale=Vector3.ONE*0.62
 glow.position=Vector3(0.62,4.55,-0.02)
 glow.material_override=_shade(Color("ffb347"),Color("ffb347"),2.0)
 glow.name="RingMoonGlow"
 hazard.add_child(glow)
 var moon=MeshInstance3D.new()
 var moon_mesh=SphereMesh.new()
 moon_mesh.radial_segments=12
 moon_mesh.rings=6
 moon.mesh=moon_mesh
 moon.scale=Vector3.ONE*0.58
 moon.position=Vector3(0.72,4.62,-0.06)
 moon.material_override=_shade(Color("120c22"),Color("241444"),0.5)
 moon.name="RingMoon"
 hazard.add_child(moon)
 # Amber end-caps marking the bar's edges across the track.
 for side in [-1,1]:
  var cap=MeshInstance3D.new()
  var cap_mesh=SphereMesh.new()
  cap_mesh.radial_segments=8
  cap_mesh.rings=4
  cap.mesh=cap_mesh
  cap.scale=Vector3.ONE*0.22
  cap.position=Vector3(side*3.3,0.12,0)
  cap.material_override=_shade(Color("7a3b18"),jump_glow,1.2)
  cap.name="RingCap"
  hazard.add_child(cap)

# Dim charging silhouette for the telegraph: the runner sees where the ring
# will appear during the warning, before the real ring launches. Static
# geometry, no motion or flash. Purple like the closed shield, with no amber
# inlay, so it never reads as the jump cue the real bar carries.
static func build_ghost() -> MeshInstance3D:
 var ghost=MeshInstance3D.new()
 ghost.name="RingGhost"
 var ghost_bar=MeshInstance3D.new()
 var ghost_bar_mesh=BoxMesh.new()
 ghost_bar_mesh.size=Vector3(6.8,0.55,0.55)
 ghost_bar.mesh=ghost_bar_mesh
 ghost_bar.position=Vector3(0,0.05,0)
 ghost_bar.material_override=_shade(Color("171029"),Color("3d2a6e"),0.35)
 ghost_bar.name="GhostBar"
 ghost.add_child(ghost_bar)
 var ghost_torus=MeshInstance3D.new()
 var ghost_torus_mesh=TorusMesh.new()
 ghost_torus_mesh.inner_radius=2.3
 ghost_torus_mesh.outer_radius=2.75
 ghost_torus_mesh.ring_segments=40
 ghost_torus_mesh.rings=14
 ghost_torus.mesh=ghost_torus_mesh
 ghost_torus.position=Vector3(0,2.9,0)
 ghost_torus.rotation_degrees.x=90
 ghost_torus.material_override=_shade(Color("2a1745"),Color("8a3fd6"),0.4)
 ghost_torus.name="GhostTorus"
 ghost.add_child(ghost_torus)
 return ghost
