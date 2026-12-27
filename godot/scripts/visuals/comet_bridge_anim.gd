extends Node3D
# Animation for the collapsing star bridge. mode "warn": the star inlays
# flicker as a crack warning. mode "collapse": the deck tips and sinks
# away, leaving the gap. Visual only; contact rules live in main.gd.
const MotionPref := preload("res://scripts/visuals/motion_pref.gd")
var mode: String = "warn"
var _t: float = 0.0
var _mats: Array = []
func _ready():
 var seen={}
 for c in get_parent().find_children('*','MeshInstance3D',true,false):
  if c.material_override and not seen.has(c.material_override):
   seen[c.material_override]=true
   _mats.append(c.material_override)
func _process(delta):
 if mode=="warn" and get_parent().global_position.z < -30.0:
  return
 _t += delta
 # C2400: reduced motion keeps the warning inlays lit and solid. The collapse
 # itself still plays, because it is the shape of the gap the player must read.
 if mode=="warn" and MotionPref.quiet(self):
  for m in _mats:
   if m.emission_enabled: m.emission_energy_multiplier = 2.2
  get_parent().visible = true
  return
 if mode=="warn":
  var pulse = 0.55+0.45*abs(sin(_t*14.0))
  for m in _mats:
   if m.emission_enabled: m.emission_energy_multiplier = 2.2*pulse
  get_parent().visible = fmod(_t,0.9) > 0.12
 else:
  get_parent().position.y = -2.2*minf(_t*3.0,1.0)
  get_parent().rotation.x = 0.9*minf(_t*3.0,1.0)
