extends RefCounted
# W8: authored collapsing star bridge for the Shadow Comet chase (story
# level 4 and chase mode). Pure geometry and materials; no external art.
# A glowing star-plank spans the full track: dark comet-stone deck, gold
# star inlays, cyan edge rails. warn() starts the inlay flicker as the
# bridge nears the runner; collapse() tips the deck away and leaves a
# full-width gap. Contact rule (owned by main.gd): harmless while whole,
# then a grounded runner anywhere on the track is caught - the only way
# through is a timed jump, never a lane dodge.

static func _shade(albedo: Color, glow: Color, energy: float, alpha: float=1.0) -> StandardMaterial3D:
 var m=StandardMaterial3D.new()
 m.albedo_color=Color(albedo,alpha)
 if alpha<1.0:
  m.transparency=BaseMaterial3D.TRANSPARENCY_ALPHA
 if energy>0:
  m.emission_enabled=true
  m.emission=glow
  m.emission_energy_multiplier=energy
 m.roughness=0.7
 return m

static func build(hazard: MeshInstance3D):
 hazard.mesh=null
 hazard.rotation=Vector3.ZERO
 var deck=Node3D.new()
 deck.name="Deck"
 hazard.add_child(deck)
 # The span is what falls away on collapse.
 var span=Node3D.new()
 span.name="Span"
 deck.add_child(span)
 var plank=MeshInstance3D.new()
 var pm=BoxMesh.new()
 pm.size=Vector3(5.6,0.10,1.5)
 plank.mesh=pm
 plank.material_override=_shade(Color("2c2a4a"),Color("000000"),0.0)
 plank.name="Plank"
 span.add_child(plank)
 # Gold star inlays: small diamond tiles across the deck.
 var stars=Node3D.new()
 stars.name="Stars"
 span.add_child(stars)
 var star_mat=_shade(Color("ffe4b8"),Color("ffd27a"),2.2)
 for i in range(5):
  var s=MeshInstance3D.new()
  var sm=BoxMesh.new()
  sm.size=Vector3(0.22,0.04,0.22)
  s.mesh=sm
  s.rotation_degrees.y=45
  s.position=Vector3((i-2)*1.05,0.07,0)
  s.material_override=star_mat
  s.name="Star%d" % i
  stars.add_child(s)
 # Cyan edge rails marking the crumbling rim.
 var rail_mat=_shade(Color("9eccec"),Color("7adfe8"),1.6)
 for side in [-1,1]:
  var r=MeshInstance3D.new()
  var rm=BoxMesh.new()
  rm.size=Vector3(0.08,0.07,1.5)
  r.mesh=rm
  r.position=Vector3(side*2.76,0.05,0)
  r.material_override=rail_mat
  r.name="Rail%d" % (0 if side<0 else 1)
  span.add_child(r)
 # The gap the fallen span leaves: a dark void across the road with
 # glowing broken edges, hidden until collapse. Kept inside the envelope.
 var gap=Node3D.new()
 gap.name="Gap"
 gap.visible=false
 deck.add_child(gap)
 var void_plate=MeshInstance3D.new()
 var vm=BoxMesh.new()
 vm.size=Vector3(5.5,0.04,1.45)
 void_plate.mesh=vm
 void_plate.position=Vector3(0,-0.04,0)
 void_plate.material_override=_shade(Color("05030a"),Color("000000"),0.0)
 void_plate.name="Void"
 gap.add_child(void_plate)
 var rim_mat=_shade(Color("ffb35c"),Color("ff8a3c"),2.6)
 for side in [-1,1]:
  var rim=MeshInstance3D.new()
  var rm2=BoxMesh.new()
  rm2.size=Vector3(0.16,0.10,1.5)
  rim.mesh=rm2
  rim.position=Vector3(side*2.62,0.02,0)
  rim.rotation_degrees.z=side*10
  rim.material_override=rim_mat
  rim.name="Rim%d" % (0 if side<0 else 1)
  gap.add_child(rim)

static func warn(hazard: MeshInstance3D):
 var stars=hazard.get_node_or_null("Deck/Span/Stars")
 if stars and stars.get_node_or_null("Flicker")==null:
  var f=preload("res://scripts/visuals/comet_bridge_anim.gd").new()
  f.name="Flicker"
  f.mode="warn"
  stars.add_child(f)

static func collapse(hazard: MeshInstance3D):
 var span=hazard.get_node_or_null("Deck/Span")
 if span and span.get_node_or_null("Collapse")==null:
  var c=preload("res://scripts/visuals/comet_bridge_anim.gd").new()
  c.name="Collapse"
  c.mode="collapse"
  span.add_child(c)
 var gap=hazard.get_node_or_null("Deck/Gap")
 if gap: gap.visible=true
