extends RefCounted
# Original engine-authored sand serpent for the Silver Dunes tall hazard.
# Pure geometry and materials; no external art, no network resource.
# A vermillion serpent rears out of a sand coil: magenta body matching the
# DODGE action color, sandy belly scales, amber eyes. Visual only: the caller
# keeps the tall-hazard envelope (1.4 x 2.5 x 1.2), lane, sway meta and cue.

static func _shade(albedo: Color, glow: Color, energy: float) -> StandardMaterial3D:
 var m=StandardMaterial3D.new()
 m.albedo_color=albedo
 if energy>0:
  m.emission_enabled=true
  m.emission=glow
  m.emission_energy_multiplier=energy
 m.roughness=0.9
 return m

static func build(hazard: MeshInstance3D):
 hazard.mesh=null
 hazard.rotation=Vector3.ZERO
 var body_mat=_shade(Color("b84569"),Color("5e1f36"),0.35)
 var belly_mat=_shade(Color("e8c98f"),Color("000000"),0.0)
 var eye_mat=_shade(Color("ffd98a"),Color("ffb84d"),1.4)
 # Sand coil at the base: two flat tori the serpent rises out of.
 for i in range(2):
  var coil=MeshInstance3D.new()
  var ring=TorusMesh.new()
  ring.inner_radius=0.31-i*0.13
  ring.outer_radius=0.57-i*0.13
  ring.rings=8
  ring.ring_segments=16
  coil.mesh=ring
  coil.position=Vector3(0,-1.12+i*0.13,0)
  coil.material_override=belly_mat
  coil.name="Coil%d" % i
  hazard.add_child(coil)
 # S-curve body: five tapering segments from the coil to the head.
 for i in range(5):
  var t=float(i)/4.0
  var seg=MeshInstance3D.new()
  var ball=SphereMesh.new()
  ball.radial_segments=10
  ball.rings=6
  ball.radius=0.26-0.10*t
  ball.height=2.0*(0.26-0.10*t)
  seg.mesh=ball
  seg.position=Vector3(0.20*sin(t*PI*1.6),-0.95+t*1.85,0.12*sin(t*PI))
  seg.material_override=body_mat
  seg.name="Body%d" % i
  hazard.add_child(seg)
 # Head: rounded skull with a snout, glowing eyes and a small crest.
 var head=MeshInstance3D.new()
 var skull=SphereMesh.new()
 skull.radial_segments=12
 skull.rings=8
 skull.radius=0.24
 skull.height=0.48
 head.mesh=skull
 head.position=Vector3(0.20*sin(PI*1.6),0.95,0.0)
 head.material_override=body_mat
 head.name="Head"
 hazard.add_child(head)
 var snout=MeshInstance3D.new()
 var snout_mesh=BoxMesh.new()
 snout_mesh.size=Vector3(0.22,0.14,0.30)
 snout.mesh=snout_mesh
 snout.position=Vector3(head.position.x,0.90,0.26)
 snout.material_override=belly_mat
 snout.name="Snout"
 hazard.add_child(snout)
 for side in [-1,1]:
  var eye=MeshInstance3D.new()
  var orb=SphereMesh.new()
  orb.radial_segments=8
  orb.rings=4
  orb.radius=0.05
  orb.height=0.10
  eye.mesh=orb
  eye.position=Vector3(head.position.x+side*0.12,1.02,0.16)
  eye.material_override=eye_mat
  eye.name="Eye%d" % (0 if side<0 else 1)
  hazard.add_child(eye)
 var crest=MeshInstance3D.new()
 var fin=PrismMesh.new()
 fin.size=Vector3(0.10,0.34,0.30)
 crest.mesh=fin
 crest.position=Vector3(head.position.x,1.05,-0.05)
 crest.material_override=belly_mat
 crest.name="Crest"
 hazard.add_child(crest)
