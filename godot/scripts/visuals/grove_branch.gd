extends RefCounted
# Authored swinging crystal branch for the Cinnamon Grove beam hazard.
# Pure geometry and materials; no external art. Two cinnamon trunk posts
# carry a bough across the lane; frost-cyan crystal pods hang from the
# bough and swing gently (visual only, inside the beam envelope). The
# caller keeps the beam envelope (1.4 x 0.4 x 1.2), lane, metas and cue.
# Contact rule is unchanged: the branch hurts unless the player slides.

static func _shade(albedo: Color, glow: Color, energy: float, alpha: float=1.0) -> StandardMaterial3D:
 var m=StandardMaterial3D.new()
 m.albedo_color=Color(albedo,alpha)
 if alpha<1.0:
  m.transparency=BaseMaterial3D.TRANSPARENCY_ALPHA
 if energy>0:
  m.emission_enabled=true
  m.emission=glow
  m.emission_energy_multiplier=energy
 m.roughness=0.8
 return m

static func build(hazard: MeshInstance3D):
 hazard.mesh=null
 hazard.rotation=Vector3.ZERO
 var bark_mat=_shade(Color("6e4a2f"),Color("000000"),0.0)
 var frost_mat=_shade(Color("cfe6f5"),Color("9eccec"),0.7)
 var crystal_mat=_shade(Color("8fd0ff"),Color("9eccec"),2.4,0.95)
 # Cinnamon trunk posts at the lane edges, leaning slightly inward.
 for side in [-1,1]:
  var post=MeshInstance3D.new()
  var trunk=CylinderMesh.new()
  trunk.top_radius=0.11
  trunk.bottom_radius=0.13
  trunk.height=0.36
  trunk.radial_segments=7
  post.mesh=trunk
  post.position=Vector3(side*0.55,0.0,0)
  post.rotation_degrees=Vector3(0,0,side*-8)
  post.material_override=bark_mat
  post.name="Post%d" % (0 if side<0 else 1)
  hazard.add_child(post)
 # Bough: one thick gnarled branch bar across the lane, gently arced.
 var prev=Vector3(-0.62,0.04,0)
 for i in range(3):
  var t=float(i+1)/3.0
  var pos=Vector3(-0.62+1.24*t,0.04+0.03*sin(t*PI),0.03*sin(t*PI*2.0))
  var seg=MeshInstance3D.new()
  var cyl=CylinderMesh.new()
  cyl.top_radius=0.12-0.04*t
  cyl.bottom_radius=0.13-0.04*t
  cyl.height=prev.distance_to(pos)*1.1
  cyl.radial_segments=8
  seg.mesh=cyl
  seg.position=(prev+pos)*0.5
  seg.look_at_from_position((prev+pos)*0.5,pos,Vector3.UP)
  seg.rotate_object_local(Vector3.RIGHT,PI/2)
  seg.material_override=bark_mat
  seg.name="Bough%d" % i
  hazard.add_child(seg)
  prev=pos
 # Frost rime: a thin icy ridge along the bough's top edge.
 var rime=MeshInstance3D.new()
 var strip=BoxMesh.new()
 strip.size=Vector3(1.24,0.04,0.10)
 rime.mesh=strip
 rime.position=Vector3(0,0.135,0)
 rime.material_override=frost_mat
 rime.name="Rime"
 hazard.add_child(rime)
 # Crystal crust studded along the bough's top.
 for i in range(5):
  var chip=MeshInstance3D.new()
  var gem0=PrismMesh.new()
  gem0.left_to_right=0.5
  gem0.size=Vector3(0.07,0.08,0.07)
  chip.mesh=gem0
  chip.position=Vector3(-0.48+0.24*i,0.145+0.015*sin((i+1)*1.3),0.02*sin(i*2.1))
  chip.rotation=Vector3(0.2*sin(i*2.3),i,0.2*sin(i*1.1))
  chip.material_override=crystal_mat
  chip.name="Crust%d" % i
  hazard.add_child(chip)
 # Crystal pods hanging under the bough, swinging subtly on their stems.
 var spots=[-0.34,-0.10,0.16,0.38]
 for i in range(spots.size()):
  var pod=MeshInstance3D.new()
  var gem=PrismMesh.new()
  gem.left_to_right=0.5
  gem.size=Vector3(0.22,0.26,0.22)
  pod.mesh=gem
  pod.position=Vector3(spots[i],-0.04-0.01*(i%2),0)
  pod.material_override=crystal_mat
  pod.name="Pod%d" % i
  pod.set_script(load("res://scripts/visuals/grove_pod_swing.gd"))
  pod.phase=i*1.7
  hazard.add_child(pod)
