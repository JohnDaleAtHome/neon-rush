extends RefCounted
# W13: the reunion diorama - Chang'e, Wu Gang and the moon-turtle beneath the
# cinnamon tree, staged as 3D scene characters ahead of the runner during the
# palace finale star-storm (plan week 13: NPCs appear as 3D scene characters,
# not only illustrations). Original primitive figures plus the existing CC0
# turtle GLB; no runtime network.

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
	mesh.radial_segments = 14
	p.mesh = mesh
	p.position = at
	p.material_override = _mat(color, glow)
	return p

static func build(parent: Node3D) -> Node3D:
	var scene = Node3D.new()
	scene.name = "ReunionScene"
	# Floating palace terrace with a gold rim.
	scene.add_child(_cyl(3.2, 2.7, 0.35, Vector3(0, -0.18, 0), Color("cfd6de")))
	var rim = MeshInstance3D.new()
	var rim_mesh = TorusMesh.new()
	rim_mesh.inner_radius = 3.0
	rim_mesh.outer_radius = 3.18
	rim_mesh.ring_segments = 28
	rim.mesh = rim_mesh
	rim.material_override = _mat(Color("d9a441"), 0.4)
	scene.add_child(rim)
	# Cinnamon tree: warm trunk, layered autumn crown.
	scene.add_child(_cyl(0.16, 0.24, 1.7, Vector3(-0.7, 0.85, -1.2), Color("6b4226")))
	# Crown as clustered puffs: the single smooth ball read as a flat orange
	# disc from the runner's distance (W26 step 10). Same envelope, leafy silhouette.
	var crown_tints = ["b4642a","c57a33","a8562a","d18a3f","9c4f24","cc7a2e","b25f2b","c98440"]
	var crown_puffs = [[-0.7,2.2,-1.2,0.85],[-1.5,1.8,-1.0,0.65],[0.05,1.85,-1.3,0.62],[-1.1,2.6,-1.1,0.55],[-0.25,2.45,-1.35,0.5],[-1.75,2.3,-1.25,0.48],[0.35,2.2,-1.1,0.45],[-0.9,1.55,-0.9,0.42]]
	for i in range(crown_puffs.size()):
		var puff = crown_puffs[i]
		scene.add_child(_sphere(puff[3], Vector3(puff[0], puff[1], puff[2]), Color(crown_tints[i])))
	# Two red lanterns hanging from the crown.
	scene.add_child(_sphere(0.14, Vector3(-1.3, 1.35, -0.7), Color("e04438"), 0.9))
	scene.add_child(_sphere(0.14, Vector3(-0.1, 1.45, -0.8), Color("e04438"), 0.9))
	# The three NPCs as 3D scene characters.
	var change = load("res://scripts/visuals/change_figure.gd").build(scene)
	change.position = Vector3(0.9, 0, -0.4)
	change.rotation_degrees.y = -12
	change.scale = Vector3.ONE * 1.35
	var wu_gang = load("res://scripts/visuals/wu_gang_figure.gd").build(scene)
	wu_gang.position = Vector3(-1.7, 0, 0.3)
	wu_gang.rotation_degrees.y = 15
	wu_gang.scale = Vector3.ONE * 1.35
	var turtle = load("res://assets/models/sea_turtle/turtle.glb").instantiate()
	turtle.name = "ReunionTurtle"
	turtle.scale = Vector3.ONE * 2.4
	turtle.position = Vector3(1.9, 0, 0.9)
	turtle.rotation_degrees.y = -35
	scene.add_child(turtle)
	# Mooncake table between them: low round table, plate, three mooncakes.
	scene.add_child(_cyl(0.42, 0.46, 0.12, Vector3(0, 0.42, 0.45), Color("8a5a2e")))
	scene.add_child(_cyl(0.07, 0.09, 0.36, Vector3(0, 0.18, 0.45), Color("6b4226")))
	scene.add_child(_cyl(0.30, 0.30, 0.03, Vector3(0, 0.50, 0.45), Color("e8e4f2")))
	for dx in [-0.13, 0.0, 0.13]:
		scene.add_child(_cyl(0.055, 0.055, 0.035, Vector3(dx, 0.535, 0.45 + (0.06 if dx == 0.0 else 0.0)), Color("e0a851"), 0.15))
	parent.add_child(scene)
	return scene
