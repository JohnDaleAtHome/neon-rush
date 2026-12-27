extends Node3D
# Flicker for the lightning gate's arc: emission pulses and an occasional
# brief dim, like a crackling charge. Visual only; the beam envelope and
# its contact rule are untouched. Children and material are cached once
# in _ready so the per-frame cost stays negligible.
const MotionPref := preload("res://scripts/visuals/motion_pref.gd")
var _t: float = 0.0
var _mats: Array = []
func _ready():
 var seen={}
 for c in get_children():
  if c is MeshInstance3D and c.material_override and not seen.has(c.material_override):
   seen[c.material_override]=true
   _mats.append(c.material_override)
func _process(delta):
 # Skip the work entirely while the gate is far from the player.
 if global_position.z < -28.0:
  return
 # C2400: reduced motion keeps the arc lit and steady instead of strobing it.
 if MotionPref.quiet(self):
  for m in _mats:
   m.emission_energy_multiplier = 2.0
  visible = true
  return
 # The tide pearl calms the storm: gates flicker at a slower rate.
 var rate = 0.4 if get_parent().get_meta("calm",false) else 1.0
 _t += delta*rate
 var pulse = 0.75+0.25*sin(_t*23.0)+0.15*sin(_t*7.3)
 for m in _mats:
  m.emission_energy_multiplier = 2.2*pulse
 visible = fmod(_t,1.7) > 0.06
