extends RefCounted
# W13: original 3D Chang'e, the moon goddess, built from primitives.
# No third-party character model and no runtime network (plan week 13:
# NPCs appear as 3D scene characters, not only illustrations).
# Origin is at the hem; the figure faces +z (toward the camera).

static func _mat(color: Color, glow := 0.0) -> StandardMaterial3D:
	var m = StandardMaterial3D.new()
	m.albedo_color = color
	m.roughness = 0.85
	if glow > 0.0:
		m.emission_enabled = true
		m.emission = color
		m.emission_energy_multiplier = glow
	return m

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

static func _ribbon(from: Vector3, to: Vector3, width: float, color: Color, glow := 0.0, sag := 0.0, curl := 0.0, segs := 1) -> Node3D:
	# A thin sash between two points. With segs > 1 it drapes along a
	# quadratic bezier: sags with gravity and curls sideways, with a slight
	# progressive roll per facet so the strip no longer reads as one flat slab.
	var root = Node3D.new()
	var dir = (to - from).normalized()
	var ctrl = (from + to) * 0.5 + Vector3(0, -sag, 0) + dir.cross(Vector3.UP).normalized() * curl
	for i in range(segs):
		var t0 = float(i) / segs
		var t1 = float(i + 1) / segs
		var a = from.lerp(ctrl, t0).lerp(ctrl.lerp(to, t0), t0)
		var b = from.lerp(ctrl, t1).lerp(ctrl.lerp(to, t1), t1)
		var p = MeshInstance3D.new()
		var mesh = BoxMesh.new()
		mesh.size = Vector3(width, 0.012, a.distance_to(b) * 1.08)
		p.mesh = mesh
		p.position = (a + b) * 0.5
		p.look_at_from_position(p.position, b, Vector3.UP)
		if segs > 1:
			p.rotate_object_local(Vector3(0, 0, 1), deg_to_rad(lerp(-14.0, 14.0, float(i) / (segs - 1))))
		p.material_override = _mat(color, glow)
		root.add_child(p)
	return root

static func build(parent: Node3D) -> Node3D:
	var figure = Node3D.new()
	figure.name = "ChangeFigure"
	# Flowing pale robe: wide hem, narrow waist, cyan glow seam like Mochi's trim.
	figure.add_child(_cyl(0.16, 0.36, 0.95, Vector3(0, 0.475, 0), Color("e8e4f2")))
	figure.add_child(_cyl(0.13, 0.16, 0.40, Vector3(0, 1.15, 0), Color("efecf6")))
	var seam = MeshInstance3D.new()
	var seam_mesh = TorusMesh.new()
	seam_mesh.inner_radius = 0.145
	seam_mesh.outer_radius = 0.165
	seam_mesh.ring_segments = 16
	seam.mesh = seam_mesh
	seam.position = Vector3(0, 0.96, 0)
	seam.material_override = _mat(Color("7fe3ff"), 0.9)
	figure.add_child(seam)
	# Wide sleeves: the classic flowing moon-goddess silhouette.
	var sleeve_l = _cyl(0.05, 0.13, 0.42, Vector3(-0.28, 1.16, 0.02), Color("e8e4f2"))
	sleeve_l.rotation_degrees = Vector3(-10, 0, -55)
	figure.add_child(sleeve_l)
	var sleeve_r = _cyl(0.05, 0.13, 0.42, Vector3(0.28, 1.16, 0.02), Color("efecf6"))
	sleeve_r.rotation_degrees = Vector3(-10, 0, 55)
	figure.add_child(sleeve_r)
	figure.add_child(_sphere(0.05, Vector3(-0.46, 1.04, 0.09), Color("f2d7c2")))
	figure.add_child(_sphere(0.05, Vector3(0.46, 1.04, 0.09), Color("f2d7c2")))
	# Head, long black hair down the back, tall bun with a gold hairpin.
	figure.add_child(_sphere(0.145, Vector3(0, 1.47, 0.01), Color("f2d7c2")))
	var hair = _sphere(0.152, Vector3(0, 1.50, -0.03), Color("211d26"))
	hair.scale = Vector3(1.0, 1.05, 1.0)
	figure.add_child(hair)
	var fall = _cyl(0.085, 0.11, 0.55, Vector3(0, 1.13, -0.14), Color("211d26"))
	fall.rotation_degrees.x = 6
	figure.add_child(fall)
	figure.add_child(_sphere(0.075, Vector3(0, 1.68, -0.02), Color("211d26")))
	var pin = _cyl(0.012, 0.012, 0.30, Vector3(0, 1.70, -0.02), Color("ffd77a"), 0.5)
	pin.rotation_degrees.z = 90
	figure.add_child(pin)
	figure.add_child(_sphere(0.022, Vector3(-0.15, 1.70, -0.02), Color("ff9ad5"), 0.6))
	figure.add_child(_sphere(0.022, Vector3(0.15, 1.70, -0.02), Color("ff9ad5"), 0.6))
	# Face: calm eyes and soft brows.
	figure.add_child(_sphere(0.016, Vector3(-0.05, 1.485, 0.135), Color("241d20")))
	figure.add_child(_sphere(0.016, Vector3(0.05, 1.485, 0.135), Color("241d20")))
	# Moon scarf: glowing ribbons over the shoulders, tails front and back.
	figure.add_child(_ribbon(Vector3(-0.14, 1.36, -0.04), Vector3(-0.42, 1.05, -0.34), 0.08, Color("9fd8ff"), 0.55, 0.07, 0.06, 3))
	figure.add_child(_ribbon(Vector3(-0.42, 1.05, -0.34), Vector3(-0.50, 0.70, -0.52), 0.07, Color("9fd8ff"), 0.55, 0.05, -0.06, 4))
	figure.add_child(_ribbon(Vector3(0.14, 1.36, -0.04), Vector3(0.42, 1.05, -0.34), 0.08, Color("9fd8ff"), 0.55, 0.07, -0.06, 3))
	figure.add_child(_ribbon(Vector3(0.42, 1.05, -0.34), Vector3(0.50, 0.70, -0.52), 0.07, Color("9fd8ff"), 0.55, 0.05, 0.06, 4))
	figure.add_child(_ribbon(Vector3(-0.13, 1.36, 0.05), Vector3(-0.24, 0.95, 0.16), 0.07, Color("9fd8ff"), 0.55, 0.02, -0.09, 4))
	figure.add_child(_ribbon(Vector3(0.13, 1.36, 0.05), Vector3(0.24, 0.95, 0.16), 0.07, Color("9fd8ff"), 0.55, 0.02, 0.09, 4))
	parent.add_child(figure)
	return figure
