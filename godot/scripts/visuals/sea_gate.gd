extends RefCounted
# Authored lightning gate for the Storm Sea beam hazard. Pure geometry and
# materials; no external art. Two storm-dark posts carry a crackling arc
# of violet-white lightning across the lane; the arc flickers (emission
# pulse only, inside the beam envelope 1.4 x 0.4 x 1.2). The caller keeps
# lane, metas and cue. Contact rule unchanged: hurts unless the player
# slides under.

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

static func build(hazard: MeshInstance3D):
 hazard.mesh=null
 hazard.rotation=Vector3.ZERO
 var post_mat=_shade(Color("3a4a5e"),Color("000000"),0.0)
 # Storm-dark posts at the lane edges, slightly inward-leaning.
 for side in [-1,1]:
  var post=MeshInstance3D.new()
  var p=CylinderMesh.new()
  p.top_radius=0.08
  p.bottom_radius=0.10
  p.height=0.36
  p.radial_segments=7
  post.mesh=p
  post.position=Vector3(side*0.56,0.0,0)
  post.rotation_degrees=Vector3(0,0,side*-6)
  post.material_override=post_mat
  post.name="Post%d" % (0 if side<0 else 1)
  hazard.add_child(post)
 # Glowing rod tips so the gate still reads when the arc blinks.
 var tip_mat=_shade(Color("cfe0ff"),Color("9eccec"),1.8)
 for side in [-1,1]:
  var tip=MeshInstance3D.new()
  var tp=SphereMesh.new()
  tp.radial_segments=7
  tp.rings=5
  tp.radius=0.07
  tp.height=0.14
  tip.mesh=tp
  tip.position=Vector3(side*0.585,0.11,0)
  tip.material_override=tip_mat
  tip.name="Tip%d" % (0 if side<0 else 1)
  hazard.add_child(tip)
 # The lightning arc: a zigzag of emissive segments spanning the posts.
 var arc_node=Node3D.new()
 arc_node.name="Arc"
 hazard.add_child(arc_node)
 var bolt_mat=_shade(Color("e8e0ff"),Color("c0a8ff"),2.8)
 var pts=[Vector3(-0.54,0.10,0),Vector3(-0.30,0.02,0.04),Vector3(-0.06,0.12,-0.03),Vector3(0.18,0.03,0.04),Vector3(0.40,0.11,-0.02),Vector3(0.54,0.06,0)]
 for i in range(pts.size()-1):
  var seg=MeshInstance3D.new()
  var b=BoxMesh.new()
  var len=pts[i].distance_to(pts[i+1])
  b.size=Vector3(0.06,0.06,len*1.15)
  seg.mesh=b
  seg.position=(pts[i]+pts[i+1])*0.5
  seg.look_at_from_position((pts[i]+pts[i+1])*0.5,pts[i+1],Vector3.UP)
  seg.material_override=bolt_mat
  seg.name="Bolt%d" % i
  arc_node.add_child(seg)
 # Static sparks dripping below the arc.
 for i in range(2):
  var spark=MeshInstance3D.new()
  var s=PrismMesh.new()
  s.size=Vector3(0.05,0.14,0.05)
  spark.mesh=s
  spark.position=Vector3(-0.18+0.36*i,-0.06,0.02)
  spark.material_override=bolt_mat
  spark.name="Spark%d" % i
  arc_node.add_child(spark)
 arc_node.set_script(load("res://scripts/visuals/sea_arc_flicker.gd"))
