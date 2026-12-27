extends Node3D
# Slow visual spin for the whirlpool's foam rings. Rotation about Y only,
# inside the low-hazard envelope; the collision rule is untouched.
const MotionPref := preload("res://scripts/visuals/motion_pref.gd")
var speed: float = 1.0
func _process(delta):
 # C2400: reduced motion stops the spin where it is.
 if MotionPref.quiet(self):
  return
 # The tide pearl calms the storm: whirlpools spin slower.
 var rate = 0.4 if get_parent().get_meta("calm",false) else 1.0
 rotation.y += speed*rate*delta
