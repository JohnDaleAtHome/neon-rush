extends RefCounted
# Authored sand serpent for the Silver Dunes tall hazard.
# A rigged jade serpent (Quaternius "Snake", CC0 - see
# assets/models/snake/LICENSE.txt) rears from a sand coil, swaying with its
# idle animation. Visual only: the caller keeps the tall-hazard envelope
# (1.4 x 2.5 x 1.2), lane, sway meta and cue.

const MotionPref := preload("res://scripts/visuals/motion_pref.gd")

static func _shade(albedo: Color, glow: Color, energy: float) -> StandardMaterial3D:
 var m=StandardMaterial3D.new()
 m.albedo_color=albedo
 if energy>0:
  m.emission_enabled=true
  m.emission=glow
  m.emission_energy_multiplier=energy
 m.roughness=0.9
 return m

static func build(hazard: MeshInstance3D):
 hazard.mesh=null
 hazard.rotation=Vector3.ZERO
 # Sand coil at the base: two flat tori the serpent rises out of.
 var belly_mat=_shade(Color("e8c98f"),Color("000000"),0.0)
 for i in range(2):
  var coil=MeshInstance3D.new()
  var ring=TorusMesh.new()
  ring.inner_radius=0.31-i*0.13
  ring.outer_radius=0.57-i*0.13
  ring.rings=8
  ring.ring_segments=16
  coil.mesh=ring
  coil.position=Vector3(0,-1.12+i*0.13,0)
  coil.material_override=belly_mat
  coil.name="Coil%d" % i
  hazard.add_child(coil)
 # Rigged serpent: faces the player (+z) turned slightly for a readable
 # silhouette, scaled so the rearing pose fills the dodge envelope.
 var serpent=load("res://assets/models/snake/snake.glb").instantiate()
 serpent.name="Head"
 serpent.scale=Vector3.ONE*0.75
 serpent.rotation_degrees=Vector3(0,42,0)
 serpent.position=Vector3(0,-1.20,0.10)
 hazard.add_child(serpent)
 var anim=null
 for c in serpent.find_children("*","AnimationPlayer",true,false):
  anim=c
 if anim:
  anim.play("SnakeArmature|Snake_Idle")
  anim.seek(randf()*2.0,true)
  # C2400 follow-up: the serpent sways for as long as it is on screen, so
  # reduced motion holds it at one frame of the idle instead. Hazards already
  # spawned keep the setting they were built with.
  if MotionPref.quiet(hazard):
   anim.speed_scale = 0.0
  # C2310: the hazard keeps a handle on its idle so a setting changed mid-run
  # (pause > Settings) reaches serpents that are already on the track.
  hazard.set_meta("serpent_anim", anim)

# C2310: apply the reduced-motion setting to a serpent that is already built.
static func refresh(hazard: Node) -> void:
 var anim = hazard.get_meta("serpent_anim", null)
 if anim is AnimationPlayer:
  anim.speed_scale = 0.0 if MotionPref.quiet(hazard) else 1.0
