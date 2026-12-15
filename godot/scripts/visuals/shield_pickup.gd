extends RefCounted
# Original engine-authored shield pickup for the track.
# Pure geometry and emissive materials; no external art, no network resource.
# A small mint charm inside a soft translucent bubble, the same green as the
# bubble that wraps Mochi while the shield is held, so the pickup reads as the
# protection it grants instead of a plain box.
# Visual only: the caller keeps the pickup envelope, meta and collection.

static func _shade(albedo: Color, glow: Color, energy: float) -> StandardMaterial3D:
 var m=StandardMaterial3D.new()
 m.albedo_color=albedo
 m.emission_enabled=true
 m.emission=glow
 m.emission_energy_multiplier=energy
 m.roughness=0.9
 return m

static func build(pickup: MeshInstance3D):
 pickup.mesh=null
 pickup.rotation=Vector3.ZERO
 # Soft translucent bubble, echoing the held-shield wrap.
 var bubble=MeshInstance3D.new()
 var bubble_mesh=SphereMesh.new()
 bubble_mesh.radius=0.32
 bubble_mesh.height=0.6
 bubble_mesh.radial_segments=14
 bubble_mesh.rings=8
 bubble.mesh=bubble_mesh
 var bmat=StandardMaterial3D.new()
 bmat.transparency=BaseMaterial3D.TRANSPARENCY_ALPHA
 bmat.albedo_color=Color("6cffb9",0.25)
 bmat.emission_enabled=true
 bmat.emission=Color("6cffb9")
 bmat.emission_energy_multiplier=0.5
 bubble.material_override=bmat
 bubble.name="ShieldPickupBubble"
 pickup.add_child(bubble)
 # Bright mint charm at the center: a tiny upright shield badge.
 var core=MeshInstance3D.new()
 var core_mesh=SphereMesh.new()
 core_mesh.radial_segments=10
 core_mesh.rings=6
 core.mesh=core_mesh
 core.scale=Vector3(0.13,0.17,0.07)
 core.material_override=_shade(Color("2f8f5b"),Color("6cffb9"),1.6)
 core.name="ShieldPickupCore"
 pickup.add_child(core)
 # Thin ring standing guard around the charm.
 var rim=MeshInstance3D.new()
 var rim_mesh=TorusMesh.new()
 rim_mesh.inner_radius=0.16
 rim_mesh.outer_radius=0.2
 rim_mesh.ring_segments=14
 rim_mesh.rings=6
 rim.mesh=rim_mesh
 rim.material_override=_shade(Color("2f8f5b"),Color("6cffb9"),1.2)
 rim.name="ShieldPickupRim"
 pickup.add_child(rim)
