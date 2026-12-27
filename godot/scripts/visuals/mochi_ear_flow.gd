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
## C2220: the sweep now follows the clip the body is playing, so the ears
## carry the state at gameplay size, where Mochi is about 30x45 pixels and the
## legs are hidden by the lane. Ears stand up and forward in the air, lie flat
## in a slide, and sweep back to the concept silhouette for Idle and Run. The
## change eases in and out over about a sixth of a second, so it never snaps.
const EAR_SWEEP := {
	"Ear1": 0.62, "Ear2": 0.78, "Ear3": 0.95,
}
## Jump: the chain nearly straightens, so the ears read as a tall silhouette.
const EAR_SWEEP_JUMP := {
	"Ear1": 0.10, "Ear2": 0.14, "Ear3": 0.20,
}
## Slide: the ears fold flat along the back.
const EAR_SWEEP_SLIDE := {
	"Ear1": 0.78, "Ear2": 0.95, "Ear3": 1.12,
}
const CHAIN := ["Ear1", "Ear2", "Ear3"]
const EASE_RATE := 6.0
var _sweep := {"Ear1": 0.62, "Ear2": 0.78, "Ear3": 0.95}
var _last_ms := -1
var _player: AnimationPlayer

func _find_player(node: Node) -> AnimationPlayer:
	if node is AnimationPlayer: return node
	var up := get_parent()
	while up != null:
		if up is AnimationPlayer: return up
		var found := _find_player_down(up)
		if found: return found
		up = up.get_parent()
	return null

func _find_player_down(node: Node) -> AnimationPlayer:
	for child in node.get_children():
		if child is AnimationPlayer: return child
		var found := _find_player_down(child)
		if found: return found
	return null

func _target_sweep() -> Dictionary:
	if _player == null:
		_player = _find_player(self)
	var clip := "" if _player == null else String(_player.current_animation)
	if clip.ends_with("Jump"): return EAR_SWEEP_JUMP
	if clip.ends_with("Slide"): return EAR_SWEEP_SLIDE
	return EAR_SWEEP

func _process_modification() -> void:
	var skel := get_skeleton()
	if skel == null: return
	var now := Time.get_ticks_msec()
	var dt := 0.0 if _last_ms < 0 else clampf((now - _last_ms) / 1000.0, 0.0, 0.1)
	_last_ms = now
	var target := _target_sweep()
	for stage in CHAIN:
		_sweep[stage] = lerpf(float(_sweep[stage]), float(target[stage]), clampf(dt * EASE_RATE, 0.0, 1.0))
	var sway := sin(now / 1000.0 * 1.7) * 0.045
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
			var angle: float = float(_sweep[stage]) + sway
			var swept := Transform3D(Basis(Vector3.RIGHT, angle) * base.basis, base.origin)
			skel.set_bone_global_pose(idx, swept)
			parent_pose = swept
			have_parent = true
