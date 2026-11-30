extends SkeletonModifier3D
## W12: sweeps Mochi's ears back toward the flowing silhouette in the tracked
## concept (docs/concept-art/mochi-main-character.webp). Runs after the
## AnimationPlayer.
## v57: ear poses are rebuilt from the rig REST chain (head pose x ear rests)
## instead of composing on the animated pose: the Idle clip holds the ears
## asymmetrically (left perked, right flopped), which read as a defect at
## review size. Rest-based posing keeps both ears identical in length and
## sweep; a small shared sway keeps them alive. Angles are radians about the
## rig X axis (model faces +Z, positive rotation tips the ear toward -Z).
const EAR_SWEEP := {
	"Ear1.L": 0.62, "Ear2.L": 0.78, "Ear3.L": 0.95,
	"Ear1.R": 0.62, "Ear2.R": 0.78, "Ear3.R": 0.95,
}
const CHAIN := ["Ear1", "Ear2", "Ear3"]
func _process_modification() -> void:
	var skel := get_skeleton()
	if skel == null: return
	var _t := Time.get_ticks_msec() / 1000.0
	var sway := sin(_t * 1.7) * 0.045
	for side in ["L", "R"]:
		var parent_pose := Transform3D.IDENTITY
		var have_parent := false
		for stage in CHAIN:
			var bone: String = "%s.%s" % [stage, side]
			var idx := skel.find_bone(bone)
			if idx < 0: continue
			var rest := skel.get_bone_rest(idx)
			var base: Transform3D
			if have_parent:
				base = parent_pose * rest
			else:
				# Ear1's parent is the head bone: keep following the animated head
				var pidx := skel.get_bone_parent(idx)
				if pidx >= 0:
					base = skel.get_bone_global_pose(pidx) * rest
				else:
					base = rest
			var angle: float = EAR_SWEEP[bone] + sway
			var swept := Transform3D(Basis(Vector3.RIGHT, angle) * base.basis, base.origin)
			skel.set_bone_global_pose(idx, swept)
			parent_pose = swept
			have_parent = true
