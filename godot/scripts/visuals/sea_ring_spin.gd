extends Node3D
# Slow visual spin for the whirlpool's foam rings. Rotation about Y only,
# inside the low-hazard envelope; the collision rule is untouched.
var speed: float = 1.0
func _process(delta):
 rotation.y += speed*delta
