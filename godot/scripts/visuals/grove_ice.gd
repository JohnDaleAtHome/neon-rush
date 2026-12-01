extends RefCounted
# Authored icy slide for the Cinnamon Grove low hazard. Pure geometry and
# materials; no external art. A frozen slick with a raised glazed lip and
# ice ridges - pale cyan, the level's frost over cinnamon ground. Visual
# only: the caller keeps the low-hazard envelope (1.4 x 0.8 x 1.2),
# lane, metas and cue. The lip stays low so a jumping player clears it.

static func _shade(albedo: Color, glow: Color, energy: float, alpha: float=1.0) -> StandardMaterial3D:
 var m=StandardMaterial3D.new()
 m.albedo_color=Color(albedo,alpha)
 if alpha<1.0:
  m.transparency=BaseMaterial3D.TRANSPARENCY_ALPHA
 if energy>0:
  m.emission_enabled=true
  m.emission=glow
  m.emission_energy_multiplier=energy
 m.roughness=0.35
 return m

static func build(hazard: MeshInstance3D):
 hazard.mesh=null
 hazard.rotation=Vector3.ZERO
 # Frozen slick: a flat glassy sheet hugging the ground.
 var sheet=MeshInstance3D.new()
 var disc=CylinderMesh.new()
 disc.top_radius=0.60
 disc.bottom_radius=0.62
 disc.height=0.05
 disc.radial_segments=20
 sheet.mesh=disc
 sheet.scale=Vector3(1,1,0.85)
 sheet.position=Vector3(0,-0.36,0)
 sheet.material_override=_shade(Color("7fb8dc"),Color("4a90c2"),0.5,0.92)
 sheet.name="Sheet"
 hazard.add_child(sheet)
 # Glazed lip around the far edge: a low icy torus, the JUMP amber swapped
 # for frost cyan while the cue keeps the action color.
 var lip=MeshInstance3D.new()
 var ring=TorusMesh.new()
 ring.inner_radius=0.46
 ring.outer_radius=0.64
 ring.rings=7
 ring.ring_segments=14
 lip.mesh=ring
 lip.scale=Vector3(1,0.55,0.85)
 lip.position=Vector3(0,-0.31,0)
 lip.material_override=_shade(Color("bfe0f8"),Color("7fb8e8"),0.8,0.97)
 lip.name="Lip"
 hazard.add_child(lip)
 # Pressure ridges: three jagged ice shards frozen mid-snap.
 for i in range(3):
  var shard=MeshInstance3D.new()
  var prism=PrismMesh.new()
  var w=0.12+0.04*i
  prism.size=Vector3(w,0.34-0.05*i,w*0.7)
  shard.mesh=prism
  shard.position=Vector3(-0.30+0.28*i,-0.32+0.10-0.02*i,-0.18+0.16*i)
  shard.rotation=Vector3(0.2*sin(i*2.1),0.6*i,0.3*sin(i*1.4))
  shard.material_override=_shade(Color("a8d4f5"),Color("6aa8e0"),0.6,0.95)
  shard.name="Shard%d" % i
  hazard.add_child(shard)
