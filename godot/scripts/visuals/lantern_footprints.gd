extends RefCounted
# W9: authored lantern footprints for the Silver Dunes payoff (story level
# 1 unlock). Pure geometry and materials; no external art. Chang'e's
# footprints read as small glowing paw-style prints - a pad with three toe
# dots - in a warm lantern glow, alternating sides along the crossing.

static func _shade(albedo: Color, glow: Color, energy: float) -> StandardMaterial3D:
 var m=StandardMaterial3D.new()
 m.albedo_color=albedo
 m.emission_enabled=true
 m.emission=glow
 m.emission_energy_multiplier=energy
 m.roughness=0.6
 return m

static func build(foot: MeshInstance3D):
 foot.mesh=null
 foot.rotation=Vector3.ZERO
 # W10 polish: brighter and slightly larger so the prints read against bright sand.
 var glow_mat=_shade(Color("ffe9c4"),Color("ffcf7a"),2.6)
 var pad=MeshInstance3D.new()
 var pm=SphereMesh.new()
 pm.radial_segments=8
 pm.rings=4
 pm.radius=0.11
 pm.height=0.22
 pad.mesh=pm
 pad.scale=Vector3(1.0,0.25,1.3)
 pad.position=Vector3(0,0.01,0.05)
 pad.material_override=glow_mat
 pad.name="Pad"
 foot.add_child(pad)
 for i in range(3):
  var toe=MeshInstance3D.new()
  var tm=SphereMesh.new()
  tm.radial_segments=6
  tm.rings=3
  tm.radius=0.045
  tm.height=0.09
  toe.mesh=tm
  toe.scale=Vector3(1.0,0.35,1.0)
  toe.position=Vector3((i-1)*0.075,0.01,-0.115)
  toe.material_override=glow_mat
  toe.name="Toe%d" % i
  foot.add_child(toe)
