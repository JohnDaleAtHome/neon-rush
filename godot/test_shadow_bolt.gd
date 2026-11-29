extends SceneTree
func _init():call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g);await process_frame
 g.set_process(false);g.mode="story";g.level=5;g.pieces=g.PIECES.duplicate();g.start_level();g.options.sound=false;g.stop_audio()
 for t in range(30):g._process(1.0/60)
 assert(g.guardian_aim_event=="warning" and not g.guardian_aim.launched)
 # Stay in the aimed lane: the bolt must still hit like the low hazard.
 for t in range(61):g._process(1.0/60)
 assert(g.guardian_aim.launched and g.guardian_aim.target_lane==1)
 var bolt=null
 for item in g.entities:
  if item.get_meta("guardian_aim",false):bolt=item
 assert(bolt!=null)
 # Original shadow-bolt visual replaces the plain low body.
 assert(bolt.mesh==null)
 assert(bolt.has_node("BoltCore") and bolt.has_node("BoltRim"))
 assert(bolt.get_node("BoltCore").material_override.emission_enabled)
 assert(bolt.get_node("BoltRim").material_override.emission==Color("8a3fd6"))
 assert(bolt.has_node("BoltEye") and bolt.has_node("BoltWisp"))
 assert(bolt.get_meta("kind")=="low")
 # The JUMP cue is unchanged.
 assert(bolt.has_meta("action_cue") and bolt.get_meta("action_cue").text=="JUMP")
 # It still travels and hits on contact; hearts drop exactly once.
 for t in range(80):g._process(1.0/60)
 assert(g.hearts==2)
 var still=false
 for item in g.entities:
  if item.get_meta("guardian_aim",false):still=true
 assert(not still)
 g.stop_audio();g.queue_free();await process_frame
 print("SHADOW_BOLT_TEST_PASS bolt art replaces low body, JUMP cue kept, aimed hit unchanged")
 quit()
