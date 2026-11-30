extends RefCounted
# W13: original 3D Wu Gang, the moon woodcutter, built from primitives.
# No third-party character model and no runtime network; replaces the flat
# witness sprite in the Cinnamon Grove kindness encounter (plan week 13:
# NPCs appear as 3D scene characters, not only illustrations).
# Origin is at the boots; the figure faces +z (toward the camera).

static func _mat(color: Color, glow := 0.0) -> StandardMaterial3D:
	var m = StandardMaterial3D.new()
	m.albedo_color = color
	m.roughness = 0.85
	if glow > 0.0:
		m.emission_enabled = true
		m.emission = color
		m.emission_energy_multiplier = glow
	return m

static func _box(size: Vector3, at: Vector3, color: Color) -> MeshInstance3D:
	var p = MeshInstance3D.new()
	var mesh = BoxMesh.new()
	mesh.size = size
	p.mesh = mesh
	p.position = at
	p.material_override = _mat(color)
	return p

static func _sphere(radius: float, at: Vector3, color: Color, glow := 0.0) -> MeshInstance3D:
	var p = MeshInstance3D.new()
	var mesh = SphereMesh.new()
	mesh.radius = radius
	mesh.height = radius * 2.0
	mesh.radial_segments = 14
	mesh.rings = 7
	p.mesh = mesh
	p.position = at
	p.material_override = _mat(color, glow)
	return p

static func _cyl(top: float, bottom: float, height: float, at: Vector3, color: Color, glow := 0.0) -> MeshInstance3D:
	var p = MeshInstance3D.new()
	var mesh = CylinderMesh.new()
	mesh.top_radius = top
	mesh.bottom_radius = bottom
	mesh.height = height
	mesh.radial_segments = 12
	p.mesh = mesh
	p.position = at
	p.material_override = _mat(color, glow)
	return p

static func build(parent: Node3D) -> Node3D:
	var figure = Node3D.new()
	figure.name = "WuGangFigure"
	# Boots.
	figure.add_child(_box(Vector3(0.15, 0.10, 0.24), Vector3(-0.11, 0.05, 0.02), Color("33291f")))
	figure.add_child(_box(Vector3(0.15, 0.10, 0.24), Vector3(0.11, 0.05, 0.02), Color("33291f")))
	# Work robe: flared skirt and torso in deep indigo, warm gold sash.
	figure.add_child(_cyl(0.21, 0.34, 0.80, Vector3(0, 0.50, 0), Color("46506b")))
	figure.add_child(_cyl(0.185, 0.215, 0.42, Vector3(0, 1.10, 0), Color("515c7a")))
	var sash = MeshInstance3D.new()
	var sash_mesh = TorusMesh.new()
	sash_mesh.inner_radius = 0.19
	sash_mesh.outer_radius = 0.235
	sash_mesh.ring_segments = 16
	sash.mesh = sash_mesh
	sash.position = Vector3(0, 0.92, 0)
	sash.rotation_degrees.x = 90
	sash.material_override = _mat(Color("d9a441"), 0.35)
	figure.add_child(sash)
	# Rolled sleeves: forearms bare, upper arms robed.
	var arm_l = _cyl(0.045, 0.055, 0.46, Vector3(-0.235, 1.10, 0.05), Color("515c7a"))
	arm_l.rotation_degrees = Vector3(-10, 0, -24)
	figure.add_child(arm_l)
	var hand_l = _sphere(0.05, Vector3(-0.315, 0.90, 0.10), Color("e8b98f"))
	figure.add_child(hand_l)
	# Right arm raised with the axe resting on the shoulder.
	var arm_r = _cyl(0.045, 0.055, 0.44, Vector3(0.27, 1.22, 0.02), Color("515c7a"))
	arm_r.rotation_degrees = Vector3(10, 0, 52)
	figure.add_child(arm_r)
	var hand_r = _sphere(0.05, Vector3(0.422, 1.40, 0.05), Color("e8b98f"))
	figure.add_child(hand_r)
	# Axe: dark wood haft, pale steel head seated on the haft's top end.
	var haft = _cyl(0.022, 0.026, 0.78, Vector3(0.50, 1.30, 0.05), Color("5a4326"))
	haft.rotation_degrees = Vector3(0, 0, 38)
	figure.add_child(haft)
	var blade = _box(Vector3(0.20, 0.13, 0.035), Vector3(0.09, 0.34, 0), Color("b9c2cc"))
	blade.material_override.metallic = 0.6
	blade.material_override.roughness = 0.35
	haft.add_child(blade)
	# Neck and collar so the head does not sit straight on the robe.
	figure.add_child(_cyl(0.05, 0.065, 0.14, Vector3(0, 1.38, 0.01), Color("e8b98f")))
	var collar = _cyl(0.10, 0.13, 0.08, Vector3(0, 1.33, 0), Color("3d465e"))
	figure.add_child(collar)
	# Head: skin sphere, dark hair cap behind, topknot with gold band.
	figure.add_child(_sphere(0.155, Vector3(0, 1.50, 0.01), Color("e8b98f")))
	var hair = _sphere(0.162, Vector3(0, 1.535, -0.035), Color("2a2320"))
	hair.scale = Vector3(1.0, 0.92, 1.0)
	figure.add_child(hair)
	figure.add_child(_cyl(0.045, 0.055, 0.10, Vector3(0, 1.70, -0.02), Color("2a2320")))
	figure.add_child(_cyl(0.058, 0.058, 0.03, Vector3(0, 1.665, -0.02), Color("d9a441"), 0.3))
	# Beard: small dark wedge under the chin, fitting the woodcutter tale.
	var beard = _cyl(0.012, 0.05, 0.11, Vector3(0, 1.405, 0.125), Color("4a3c32"))
	beard.rotation_degrees.x = 14
	figure.add_child(beard)
	# Eyes and calm brows, facing the camera.
	figure.add_child(_sphere(0.018, Vector3(-0.055, 1.515, 0.145), Color("1d1712")))
	figure.add_child(_sphere(0.018, Vector3(0.055, 1.515, 0.145), Color("1d1712")))
	var brow_l = _box(Vector3(0.055, 0.012, 0.012), Vector3(-0.055, 1.555, 0.148), Color("2a2320"))
	brow_l.rotation_degrees.z = 8
	figure.add_child(brow_l)
	var brow_r = _box(Vector3(0.055, 0.012, 0.012), Vector3(0.055, 1.555, 0.148), Color("2a2320"))
	brow_r.rotation_degrees.z = -8
	figure.add_child(brow_r)
	parent.add_child(figure)
	return figure
