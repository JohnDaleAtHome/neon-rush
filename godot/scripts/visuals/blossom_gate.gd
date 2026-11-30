extends RefCounted
# W9: authored blossom gate for the Cinnamon Grove payoff (story level 2
# unlock). Pure geometry and materials; no external art. Two cassia-wood
# posts carry a blossom-crowned lintel over the crossing; as the walk
# proceeds the lintel lifts and the blossoms brighten - Wu Gang's gate
# opening for the offered blossom.

static func _shade(albedo: Color, glow: Color, energy: float, alpha: float=1.0) -> StandardMaterial3D:
 var m=StandardMaterial3D.new()
 m.albedo_color=Color(albedo,alpha)
 if alpha<1.0:
  m.transparency=BaseMaterial3D.TRANSPARENCY_ALPHA
 if energy>0:
  m.emission_enabled=true
  m.emission=glow
  m.emission_energy_multiplier=energy
 m.roughness=0.7
 return m

static func build(gate: Node3D):
 var node=Node3D.new()
 node.name="BlossomGate"
 node.position=Vector3(0,0,-30)
 gate.add_child(node)
 var wood_mat=_shade(Color("6e4a2a"),Color("000000"),0.0)
 for side in [-1,1]:
  var post=MeshInstance3D.new()
  var pm=CylinderMesh.new()
  pm.top_radius=0.22
  pm.bottom_radius=0.28
  pm.height=3.2
  pm.radial_segments=7
  post.mesh=pm
  post.position=Vector3(side*3.2,1.6,0)
  post.rotation_degrees=Vector3(0,0,side*-4)
  post.material_override=wood_mat
  post.name="Post%d" % (0 if side<0 else 1)
  node.add_child(post)
 var lintel=MeshInstance3D.new()
 var lm=BoxMesh.new()
 lm.size=Vector3(7.0,0.34,0.34)
 lintel.mesh=lm
 lintel.position=Vector3(0,3.1,0)
 lintel.material_override=wood_mat
 lintel.name="Lintel"
 node.add_child(lintel)
 # Cinnamon blossom clusters along the lintel.
 var bloom_mat=_shade(Color("f5b8c9"),Color("ff9db8"),1.2)
 for i in range(5):
  var bloom=MeshInstance3D.new()
  var bm=SphereMesh.new()
  bm.radial_segments=7
  bm.rings=5
  bm.radius=0.16
  bm.height=0.3
  bloom.mesh=bm
  bloom.position=Vector3((i-2)*1.4,3.34,0)
  bloom.material_override=bloom_mat
  bloom.name="Bloom%d" % i
  node.add_child(bloom)

# The gate opens as the walk proceeds: lintel and blossoms rise, blossoms
# brighten. t is the unlock walk time in seconds (0..5).
static func update(gate: Node3D, t: float, reduced: bool=false):
 var node=gate.get_node_or_null("BlossomGate")
 if node==null: return
 var lift=0.6*minf(t/2.5,1.0)
 var lintel=node.get_node_or_null("Lintel")
 if lintel: lintel.position.y=3.1+lift
 var energy=1.2+1.6*minf(t/2.5,1.0)
 for i in range(5):
  var bloom=node.get_node_or_null("Bloom%d" % i)
  if bloom:
   bloom.position.y=3.34+lift
   if not reduced and bloom.material_override: bloom.material_override.emission_energy_multiplier=energy
