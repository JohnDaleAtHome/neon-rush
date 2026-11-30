extends SkeletonModifier3D
## W12: sweeps Mochi's ears back toward the flowing silhouette in the tracked
## concept (docs/concept-art/mochi-main-character.webp). Runs after the
## AnimationPlayer, so every clip keeps its own ear motion plus this shared
## swept offset. Angles are radians about the rig X axis (model faces +Z, so a
## positive rotation tips the ear toward -Z in this rig, behind the head).
const EAR_SWEEP := {
	"Ear1.L": 0.75, "Ear2.L": 0.92, "Ear3.L": 1.10,
	"Ear1.R": 0.75, "Ear2.R": 0.92, "Ear3.R": 1.10,
}
func _process_modification() -> void:
	var skel := get_skeleton()
	if skel == null: return
	for bone in EAR_SWEEP:
		var idx := skel.find_bone(bone)
		if idx < 0: continue
		var pose := skel.get_bone_global_pose(idx)
		var swept := Basis(Vector3.RIGHT, EAR_SWEEP[bone])
		skel.set_bone_global_pose(idx, Transform3D(swept * pose.basis, pose.origin))
