extends MeshInstance3D
# Gentle visual swing for the crystal pods on the Cinnamon Grove branch.
# Rotation only, a few degrees around the stem: the pod stays inside the
# beam envelope, so the collision rule is untouched.
const MotionPref := preload("res://scripts/visuals/motion_pref.gd")
var phase: float = 0.0
func _process(_delta):
 # C2400: reduced motion holds the pod still instead of swinging it.
 if MotionPref.quiet(self):
  rotation.z = 0.0
  rotation.x = 0.0
  return
 rotation.z = 0.10*sin(Time.get_ticks_msec()/1000.0*2.2+phase)
 rotation.x = 0.06*sin(Time.get_ticks_msec()/1000.0*1.7+phase*1.3)
