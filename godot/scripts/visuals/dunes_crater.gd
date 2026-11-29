extends RefCounted
# Authored crater pit for the Silver Dunes low hazard.
# A deep, dark impact pit ringed by jagged amber-lit rocks - the "crater
# lips" the level text describes. Pure geometry and materials. Visual only:
# the caller keeps the low-hazard envelope (1.4 x 0.8 x 1.2), lane, metas
# and cue. The rim stays low so a jumping player clears it.

static func _shade(albedo: Color, glow: Color, energy: float) -> StandardMaterial3D:
 var m=StandardMaterial3D.new()
 m.albedo_color=albedo
 if energy>0:
  m.emission_enabled=true
  m.emission=glow
  m.emission_energy_multiplier=energy
 m.roughness=0.95
 return m

static func build(hazard: MeshInstance3D):
 hazard.mesh=null
 hazard.rotation=Vector3.ZERO
 # Deep pit: three stacked discs stepping down and darkening into shadow.
 var depths=[Vector3(0.56,-0.28,0.46),Vector3(0.42,-0.33,0.34),Vector3(0.26,-0.375,0.22)]
 var shades=[Color("241838"),Color("120b20"),Color("05030a")]
 for i in range(3):
  var disc=MeshInstance3D.new()
  var cyl=CylinderMesh.new()
  cyl.top_radius=depths[i].x
  cyl.bottom_radius=depths[i].x
  cyl.height=0.05
  cyl.radial_segments=18
  disc.mesh=cyl
  disc.scale=Vector3(1,1,0.83)
  disc.position=Vector3(0,depths[i].y,0)
  var glow=0.4 if i==0 else 0.15
  disc.material_override=_shade(shades[i],Color("2c1d52"),glow)
  disc.name="Pit" if i==0 else "PitDeep%d" % i
  hazard.add_child(disc)
 # Jagged rim: angular rocks leaning outward, amber under-glow toward the pit.
 var rim_mat=_shade(Color("e4a35b"),Color("6e4a1e"),0.4)
 var dark_rim=_shade(Color("8a5a2e"),Color("4a2c10"),0.25)
 var lip=MeshInstance3D.new()
 var lip_mesh=TorusMesh.new()
 lip_mesh.inner_radius=0.46
 lip_mesh.outer_radius=0.66
 lip_mesh.rings=6
 lip_mesh.ring_segments=9
 lip.mesh=lip_mesh
 lip.scale=Vector3(1,0.30,0.83)
 lip.position=Vector3(0,-0.30,0)
 lip.material_override=dark_rim
 lip.name="Lip"
 hazard.add_child(lip)
 for i in range(7):
  var a=(float(i)/7.0)*TAU+0.35*sin(i*2.7)
  var rock=MeshInstance3D.new()
  var prism=PrismMesh.new()
  var w=0.16+0.05*sin(i*1.9)
  var h=0.16+0.10*abs(sin(i*2.3))
  prism.size=Vector3(w,h,w*0.8)
  rock.mesh=prism
  rock.position=Vector3(cos(a)*0.56,-0.34+h*0.3,sin(a)*0.46)
  rock.rotation=Vector3(0.3*sin(i*3.1),a,0.4*sin(i*1.3))
  rock.material_override=rim_mat if i%2==0 else dark_rim
  rock.name="RimRock%d" % i
  hazard.add_child(rock)
 # A few ejecta stones flung just outside the rim.
 var stone_mat=_shade(Color("cbb083"),Color("000000"),0.0)
 var spots=[Vector2(0.62,0.26),Vector2(-0.58,-0.28),Vector2(0.14,-0.44)]
 for i in range(spots.size()):
  var stone=MeshInstance3D.new()
  var rock2=SphereMesh.new()
  rock2.radial_segments=6
  rock2.rings=4
  var r=0.09+0.03*i
  rock2.radius=r
  rock2.height=2.0*r
  stone.mesh=rock2
  stone.position=Vector3(spots[i].x,-0.40+r,spots[i].y)
  stone.material_override=stone_mat
  stone.name="Ejecta%d" % i
  hazard.add_child(stone)
