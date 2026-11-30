extends RefCounted
# Authored whirlpool for the Storm Sea low hazard. Pure geometry and
# materials; no external art. Foam rings spin slowly around a dark funnel
# (visual rotation only, inside the low envelope 1.4 x 0.8 x 1.2). The
# caller keeps lane, metas and cue. Contact rule unchanged: hurts on the
# ground, cleared by a jump.

static func _shade(albedo: Color, glow: Color, energy: float, alpha: float=1.0) -> StandardMaterial3D:
 var m=StandardMaterial3D.new()
 m.albedo_color=Color(albedo,alpha)
 if alpha<1.0:
  m.transparency=BaseMaterial3D.TRANSPARENCY_ALPHA
 if energy>0:
  m.emission_enabled=true
  m.emission=glow
  m.emission_energy_multiplier=energy
 m.roughness=0.6
 return m

static func build(hazard: MeshInstance3D):
 hazard.mesh=null
 hazard.rotation=Vector3.ZERO
 var foam_mat=_shade(Color("f2faff"),Color("bfe4ff"),1.6,0.95)
 var water_mat=_shade(Color("22445e"),Color("17334a"),0.25)
 # Dark funnel at the center, nearly flush with the water surface.
 var funnel=MeshInstance3D.new()
 var disc=CylinderMesh.new()
 disc.top_radius=0.20
 disc.bottom_radius=0.20
 disc.height=0.04
 disc.radial_segments=14
 funnel.mesh=disc
 funnel.position=Vector3(0,-0.375,0)
 funnel.material_override=_shade(Color("0d2033"),Color("123246"),0.4)
 funnel.name="Funnel"
 hazard.add_child(funnel)
 # Three spinning foam rings shrinking toward the funnel.
 var rings=[[0.58,-0.30,1.0],[0.42,-0.33,-1.4],[0.27,-0.355,1.9]]
 for i in range(3):
  var ring_node=Node3D.new()
  ring_node.name="Ring%d" % i
  ring_node.position=Vector3(0,rings[i][1],0)
  hazard.add_child(ring_node)
  var torus=MeshInstance3D.new()
  var t=TorusMesh.new()
  t.inner_radius=rings[i][0]-0.055
  t.outer_radius=rings[i][0]
  t.rings=7
  t.ring_segments=18
  torus.mesh=t
  torus.scale=Vector3(1,0.30,0.85)
  torus.material_override=water_mat
  torus.name="Water%d" % i
  ring_node.add_child(torus)
  # Foam blobs on the ring make the spin visible.
  for j in range(3):
   var a=j*TAU/3.0+i*0.7
   var blob=MeshInstance3D.new()
   var b=SphereMesh.new()
   b.radial_segments=6
   b.rings=4
   b.radius=0.09
   b.height=0.18
   blob.mesh=b
   blob.scale=Vector3(1.4,0.8,1.0)
   blob.rotation_degrees=Vector3(0,-rad_to_deg(a)+25,0)
   blob.position=Vector3(cos(a)*rings[i][0]*0.93,0.05,sin(a)*rings[i][0]*0.79)
   blob.material_override=foam_mat
   blob.name="Foam%d" % j
   ring_node.add_child(blob)
  ring_node.set_script(load("res://scripts/visuals/sea_ring_spin.gd"))
  ring_node.speed=rings[i][2]
 # Two spray flecks thrown off the outer ring.
 for i in range(2):
  var spray=MeshInstance3D.new()
  var sp=SphereMesh.new()
  sp.radial_segments=5
  sp.rings=3
  sp.radius=0.035
  sp.height=0.07
  spray.mesh=sp
  spray.position=Vector3(0.30-0.55*i,-0.27,0.20+0.12*i)
  spray.material_override=foam_mat
  spray.name="Spray%d" % i
  hazard.add_child(spray)
