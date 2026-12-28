extends Node
## FestivalDecor - Moon Festival dressing overlay for the Neon Meadow (theme 0).
##
## Integration contract:
##   _ready():            festival_decor = load("res://scripts/visuals/festival_decor.gd").new()
##                        add_child(festival_decor)
##   build_level_props(): after the meadow branch ->
##                        if meadow_visual and meadow_visual.build_props(self, index):
##                          if festival_decor: festival_decor.build(self, index)
##                          return
##
## All props are appended to main's scene_props so the existing scroll/wrap/free
## logic in main is reused unchanged. Built only for theme 0 with light mode off
## (build_level_props already early-returns for index < 0 or options.light).

const THEME_INDEX := 0

# Banner pieces stay fixed at the start gate instead of scrolling with the
# world; they are rebuilt (and freed) with each build_level_props pass.
var static_props: Array = []

func clear_static() -> void:
	for p in static_props:
		if is_instance_valid(p): p.queue_free()
	static_props.clear()

func build(main_node, index: int) -> bool:
	clear_static()
	if index != THEME_INDEX or main_node.options.get("light", false):
		return false
	_build_lantern_poles(main_node)
	_build_festival_banner(main_node)
	_build_mooncake_table(main_node)
	_build_osmanthus(main_node)
	return true

func _build_lantern_poles(m) -> void:
	# C2399al: the ten poles share one shaft and one cap each, so those twenty
	# meshes draw as two multi-meshes. The globes keep their own nodes because
	# each one carries a glow sprite parented to it.
	var shaft_entries: Array = []
	var cap_entries: Array = []
	var globe_entries: Array = []
	for i in range(10):
		var side := -1 if i % 2 == 0 else 1
		var at := Vector3(side * 5.8, 0.0, -10.0 - i * 13.5)
		at.y = m.meadow_visual._bank_height(at.x, at.z)
		var shaft_at := at + Vector3(0, 1.7, 0)
		var cap_at := at + Vector3(0, 3.32, 0)
		shaft_entries.append([shaft_at.x, shaft_at.y, shaft_at.z, Basis.IDENTITY, 0.0])
		cap_entries.append([cap_at.x, cap_at.y, cap_at.z, Basis.IDENTITY, 0.0])
		var globe_at := at + Vector3(0, 2.86, 0)
		globe_entries.append([globe_at.x, globe_at.y, globe_at.z, Basis.IDENTITY, 0.0])
		# The glow used to hang off the globe node; it hangs off an anchor at the
		# same point now, so it scrolls and wraps with the pole exactly as before.
		var glow_anchor := Node3D.new()
		glow_anchor.position = globe_at
		m.add_child(glow_anchor)
		m.add_glow(glow_anchor, Color(1.0, 0.66, 0.30, 0.25), 0.028)
		m.scene_props.append(glow_anchor)
	var shaft_mesh := CylinderMesh.new()
	shaft_mesh.top_radius = 0.09
	shaft_mesh.bottom_radius = 0.13
	shaft_mesh.height = 3.4
	var pole_batch = load("res://scripts/visuals/meadow_batch.gd").new()
	pole_batch.kind = "lantern_pole"
	m.add_child(pole_batch)
	pole_batch.setup(shaft_mesh, m.material(Color("9c3d34")), shaft_entries, Callable())
	m.batched_props.append(pole_batch)
	var cap_mesh := BoxMesh.new()
	cap_mesh.size = Vector3(0.34, 0.1, 0.34)
	var cap_batch = load("res://scripts/visuals/meadow_batch.gd").new()
	cap_batch.kind = "lantern_cap"
	m.add_child(cap_batch)
	cap_batch.setup(cap_mesh, m.material(Color("c9a24e")), cap_entries, Callable())
	m.batched_props.append(cap_batch)
	var globe_mesh := SphereMesh.new()
	globe_mesh.radius = 0.30
	globe_mesh.height = 0.56
	globe_mesh.radial_segments = 18
	globe_mesh.rings = 9
	var globe_batch = load("res://scripts/visuals/meadow_batch.gd").new()
	globe_batch.kind = "lantern_globe"
	m.add_child(globe_batch)
	globe_batch.setup(globe_mesh, m.material(Color("ffd98a"), true), globe_entries, Callable())
	m.batched_props.append(globe_batch)

func _build_festival_banner(m) -> void:
	var z := -34.0
	for side in [-1, 1]:
		var pole_mesh := CylinderMesh.new()
		pole_mesh.top_radius = 0.11
		pole_mesh.bottom_radius = 0.15
		pole_mesh.height = 4.6
		var pole := MeshInstance3D.new()
		pole.mesh = pole_mesh
		pole.position = Vector3(side * 4.4, 2.3, z)
		pole.material_override = m.material(Color("9c3d34"))
		m.add_child(pole)
		static_props.append(pole)
		var knob_mesh := SphereMesh.new()
		knob_mesh.radius = 0.18
		knob_mesh.height = 0.3
		var knob := MeshInstance3D.new()
		knob.mesh = knob_mesh
		knob.position = Vector3(side * 4.4, 4.68, z)
		knob.material_override = m.material(Color("c9a24e"))
		m.add_child(knob)
		static_props.append(knob)
	var cloth = m.box(Vector3(8.8, 0.95, 0.06), Vector3(0, 3.9, z), Color("b3312a"))
	cloth.set_meta("festival_banner", true)
	static_props.append(cloth)
	for y in [3.48, 4.32]:
		var trim = m.box(Vector3(8.8, 0.09, 0.07), Vector3(0, y, z), Color("c9a24e"))
		static_props.append(trim)
	# Full moon disc with a jade-rabbit silhouette, facing the oncoming runner.
	var disc_mesh := SphereMesh.new()
	disc_mesh.radius = 0.34
	disc_mesh.height = 0.68
	var disc := MeshInstance3D.new()
	disc.mesh = disc_mesh
	disc.scale = Vector3(1.0, 1.0, 0.18)
	disc.position = Vector3(-0.55, 3.9, z + 0.08)
	disc.material_override = m.material(Color("f5ead0"), true)
	m.add_child(disc)
	static_props.append(disc)
	var rabbit := Node3D.new()
	rabbit.position = Vector3(0.45, 3.82, z + 0.08)
	var body_mesh := SphereMesh.new()
	body_mesh.radius = 0.16
	body_mesh.height = 0.26
	var body := MeshInstance3D.new()
	body.mesh = body_mesh
	body.material_override = m.material(Color("c9a24e"))
	rabbit.add_child(body)
	for ear_x in [-0.05, 0.05]:
		var ear_mesh := BoxMesh.new()
		ear_mesh.size = Vector3(0.05, 0.2, 0.04)
		var ear := MeshInstance3D.new()
		ear.mesh = ear_mesh
		ear.position = Vector3(ear_x, 0.2, 0)
		ear.material_override = m.material(Color("c9a24e"))
		rabbit.add_child(ear)
	m.add_child(rabbit)
	static_props.append(rabbit)

func _build_mooncake_table(m) -> void:
	var at := Vector3(5.2, 0.0, -15.0)
	at.y = m.meadow_visual._bank_height(at.x, at.z)
	var top_mesh := CylinderMesh.new()
	top_mesh.top_radius = 0.55
	top_mesh.bottom_radius = 0.55
	top_mesh.height = 0.08
	var top := MeshInstance3D.new()
	top.mesh = top_mesh
	top.position = at + Vector3(0, 0.78, 0)
	top.material_override = m.material(Color("7a4a2e"))
	m.add_child(top)
	m.scene_props.append(top)
	var leg_mesh := CylinderMesh.new()
	leg_mesh.top_radius = 0.08
	leg_mesh.bottom_radius = 0.12
	leg_mesh.height = 0.78
	var leg := MeshInstance3D.new()
	leg.mesh = leg_mesh
	leg.position = at + Vector3(0, 0.39, 0)
	leg.material_override = m.material(Color("5e3822"))
	m.add_child(leg)
	m.scene_props.append(leg)
	var spots := [Vector3(-0.2, 0.86, -0.12), Vector3(0.16, 0.86, -0.18), Vector3(0.02, 0.86, 0.14), Vector3(-0.02, 0.95, -0.02)]
	for spot in spots:
		var cake_mesh := CylinderMesh.new()
		cake_mesh.top_radius = 0.16
		cake_mesh.bottom_radius = 0.16
		cake_mesh.height = 0.09
		var cake := MeshInstance3D.new()
		cake.mesh = cake_mesh
		cake.position = at + spot
		cake.material_override = m.material(Color("d9a05a"))
		m.add_child(cake)
		m.scene_props.append(cake)

func _build_osmanthus(m) -> void:
	var at := Vector3(-6.8, 0.0, -52.0)
	at.y = m.meadow_visual._bank_height(at.x, at.z)
	for i in range(3):
		var leaf_mesh := SphereMesh.new()
		leaf_mesh.radius = 0.75 + 0.2 * i
		leaf_mesh.height = leaf_mesh.radius * 1.7
		var leaf := MeshInstance3D.new()
		leaf.mesh = leaf_mesh
		leaf.position = at + Vector3(0.5 * i - 0.4, 1.0 + 0.45 * i, 0.3 * i)
		leaf.material_override = m.material(Color("2e4a34"))
		m.add_child(leaf)
		m.scene_props.append(leaf)
	var prng := RandomNumberGenerator.new()
	prng.seed = 20261201
	# C2399ak: the twelve blossoms are one sphere and one colour, so they draw as
	# one multi-mesh instead of twelve draw calls.
	var blossom_mesh := SphereMesh.new()
	blossom_mesh.radius = 0.17
	blossom_mesh.height = 0.30
	var blossom_entries: Array = []
	for i in range(12):
		var spot := at + Vector3(prng.randf_range(-1.5, 1.7), prng.randf_range(1.1, 2.7), prng.randf_range(-0.9, 1.2))
		blossom_entries.append([spot.x, spot.y, spot.z, Basis.IDENTITY, 0.0])
	var blossom_batch = load("res://scripts/visuals/meadow_batch.gd").new()
	blossom_batch.kind = "osmanthus"
	m.add_child(blossom_batch)
	blossom_batch.setup(blossom_mesh, m.material(Color("ffca4a"), true), blossom_entries, Callable())
	m.batched_props.append(blossom_batch)
