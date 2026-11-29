extends RefCounted
# Original engine-authored crater pit for the Silver Dunes low hazard.
# Pure geometry and materials; no external art, no network resource.
# A dark pit ringed by a raised amber lip (the JUMP action color) with
# scattered ejecta stones - the "crater lips" the level text describes.
# Visual only: the caller keeps the low-hazard envelope (1.4 x 0.8 x 1.2),
# lane, metas and cue. The lip stays low so a jumping player clears it.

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
 # Dark pit floor, nearly flush with the ground.
 var pit=MeshInstance3D.new()
 var disc=CylinderMesh.new()
 disc.top_radius=0.56
 disc.bottom_radius=0.56
 disc.height=0.06
 disc.radial_segments=18
 pit.mesh=disc
 pit.scale=Vector3(1,1,0.83)
 pit.position=Vector3(0,-0.36,0)
 pit.material_override=_shade(Color("171029"),Color("2c1d52"),0.5)
 pit.name="Pit"
 hazard.add_child(pit)
 # Raised amber lip, squashed flat and slightly elliptical to fit the lane.
 var lip=MeshInstance3D.new()
 var ring=TorusMesh.new()
 ring.inner_radius=0.43
 ring.outer_radius=0.67
 ring.rings=8
 ring.ring_segments=18
 lip.mesh=ring
 lip.scale=Vector3(1,0.55,0.83)
 lip.position=Vector3(0,-0.28,0)
 lip.material_override=_shade(Color("e4a35b"),Color("6e4a1e"),0.35)
 lip.name="Lip"
 hazard.add_child(lip)
 # Ejecta stones scattered just outside the lip.
 var stone_mat=_shade(Color("cbb083"),Color("000000"),0.0)
 var spots=[Vector2(0.58,0.28),Vector2(-0.55,-0.30),Vector2(0.18,-0.42)]
 for i in range(spots.size()):
  var stone=MeshInstance3D.new()
  var rock=SphereMesh.new()
  rock.radial_segments=6
  rock.rings=4
  var r=0.09+0.03*i
  rock.radius=r
  rock.height=2.0*r
  stone.mesh=rock
  stone.position=Vector3(spots[i].x,-0.40+r,spots[i].y)
  stone.material_override=stone_mat
  stone.name="Ejecta%d" % i
  hazard.add_child(stone)
