extends MultiMeshInstance3D
## C2399ah: the Meadow's flower clumps are one MeshInstance3D each, so each one
## costs a draw call. They all scroll at the same speed, and the only thing that
## changes per frame is their z (with the same 145 m wrap the scroll loop uses)
## and their bank height, which is a function of x and z. A MultiMesh draws the
## whole group in one call; this node advances the instances with exactly the
## arithmetic main's scroll loop and meadow_visual._process used per node, so
## the result is pixel-identical to the nodes it replaces.

var kind := ""
# Instances that ride a moving node: the node keeps its own wrap, and the batch
# re-reads its position each frame instead of advancing on its own.
var followers: Array = []
var follower_local: Array[Transform3D] = []
var base_x := PackedFloat32Array()
var base_y := PackedFloat32Array()
var base_z := PackedFloat32Array()
var inst_basis: Array[Basis] = []
var clearance := PackedFloat32Array()
var bank: Callable = Callable()

# C2400a: the built field, kept so a reused batch starts exactly where a fresh
# build would have put it (the build is deterministic - one seed, one sequence).
var built_y := PackedFloat32Array()
var built_z := PackedFloat32Array()

func reset_to_built() -> void:
	base_z = built_z.duplicate()
	base_y = built_y.duplicate()
	for i in range(base_z.size()):
		_push(i)

func setup(mesh: Mesh, mat: Material, entries: Array, bank_height: Callable) -> void:
	multimesh = MultiMesh.new()
	multimesh.transform_format = MultiMesh.TRANSFORM_3D
	multimesh.mesh = mesh
	multimesh.instance_count = entries.size()
	material_override = mat
	bank = bank_height
	for i in range(entries.size()):
		var e: Array = entries[i]
		base_x.append(float(e[0]))
		base_y.append(float(e[1]))
		base_z.append(float(e[2]))
		inst_basis.append(e[3])
		clearance.append(float(e[4]))
		_push(i)
	built_y = base_y.duplicate()
	built_z = base_z.duplicate()

func _push(i: int) -> void:
	multimesh.set_instance_transform(i, Transform3D(inst_basis[i], Vector3(base_x[i], base_y[i], base_z[i])))

# Copy each follower's current transform into its instance.
func sync_followers() -> void:
	if followers.is_empty() or follower_local.is_empty(): return
	var off: Transform3D = follower_local[0]
	for i in range(followers.size()):
		var node: Node3D = followers[i]
		if not is_instance_valid(node): continue
		multimesh.set_instance_transform(i, node.transform * off)

# Same step main applies to a prop node: move z, wrap past 10 back 145, then
# re-seat the instance on the bank for its new z.
func advance(dz: float) -> void:
	for i in range(base_z.size()):
		base_z[i] += dz
		if base_z[i] > 10.0:
			base_z[i] -= 145.0
		if bank.is_valid():
			base_y[i] = clearance[i] + float(bank.call(base_x[i], base_z[i]))
		_push(i)
