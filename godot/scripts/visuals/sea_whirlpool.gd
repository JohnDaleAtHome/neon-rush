extends RefCounted
# Authored whirlpool for the Storm Sea low hazard. Pure geometry and
# materials; no external art. Foam rings spin slowly around a dark funnel
# (visual rotation only, inside the low envelope 1.4 x 0.8 x 1.2). The
# caller keeps lane, metas and cue. Contact rule unchanged: hurts on the
# ground, cleared by a jump.
# C2216: the rings are pale foam with a bright throat and a raised outer lip,
# so the hazard reads at 844x390 and 320x568 instead of vanishing into the
# paving. Geometry stays inside the same envelope; nothing about the hurt
# zone, the cue or the spin changes.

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
 var foam_mat=_shade(Color("dff4ff"),Color("c9ecff"),1.6,0.95)
 var water_mat=_shade(Color("3f8299"),Color("2f6f86"),0.55)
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
 # A bright throat ring keeps the dark hole crisp against the pale rings.
 var throat=MeshInstance3D.new()
 var throat_mesh=TorusMesh.new()
 throat_mesh.inner_radius=0.19
 throat_mesh.outer_radius=0.26
 throat_mesh.rings=8
 throat_mesh.ring_segments=18
 throat.mesh=throat_mesh
 throat.position=Vector3(0,-0.355,0)
 throat.scale=Vector3(1,0.42,0.85)
 throat.material_override=foam_mat
 throat.name="Throat"
 hazard.add_child(throat)
 # Raised foam lip on the outer rim: at the shallow camera angle a flat ring
 # alone has almost no silhouette, and this 14cm band is what carries the
 # whirlpool's read from 16m out.
 var lip=MeshInstance3D.new()
 var lip_mesh=TorusMesh.new()
 lip_mesh.inner_radius=0.52
 lip_mesh.outer_radius=0.64
 lip_mesh.rings=10
 lip_mesh.ring_segments=22
 lip.mesh=lip_mesh
 lip.position=Vector3(0,-0.33,0)
 lip.scale=Vector3(1,1.0,0.85)
 lip.material_override=_shade(Color("cfeefb"),Color("b7e4f7"),1.2)
 lip.name="Lip"
 hazard.add_child(lip)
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
  # C2216: four per ring instead of three, so a ring reads as a foam circle
  # rather than a few specks. Blob size is unchanged and the count stays low
  # because each blob is its own draw call.
  for j in range(4):
   var a=j*TAU/4.0+i*0.7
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
