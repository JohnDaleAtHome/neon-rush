extends SceneTree
# Step 43 probe: input edges - lane clamps, jump buffer (fire + expiry), slide gating, rapid inputs.
var g
func _init(): call_deferred("run")
func step(n):
 for i in range(n):
  g.spawn_time = 9999
  g._process(1.0/60.0)
func spawn_beam():
 var b = g.box(Vector3(6.8,0.8,0.9), Vector3(g.player.position.x, 1.0, 0.5), Color("a862b5"))
 b.set_meta("kind","beam"); b.set_meta("lane",1)
 g.entities.append(b)
func run():
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode="story"; g.level=1; g.pieces=["Moon Dew Vial"]; g.options.sound=false
 g.start_level(); g.stop_audio(); g.rng.seed=223
 g.hearts=99; g.spawn_time=9999
 # 1: lane clamps
 g.lane=0; g.input_action(-1)
 var c0=g.lane
 g.lane=2; g.input_action(1)
 print("CLAMP: left_edge=",c0," right_edge=",g.lane," (0 and 2 expected)")
 # rapid alternating inputs stay in range
 for i in range(10): g.input_action(-1 if i%2==0 else 1)
 print("RAPID: lane=",g.lane," in_range=",g.lane>=0 and g.lane<=2)
 # 2: jump buffer fires on landing
 g.input_action(0)  # grounded jump
 step(51)  # ~0.85s airborne
 g.input_action(0)  # airborne -> buffered
 step(30)  # landing + refire
 print("BUFFER: height_after=",g.height," (>0.05 means buffered jump refired)")
 # 3: buffer expires when set early in the jump
 g.height=0.0; g.velocity=0.0
 g.input_action(0)
 step(6)   # ~0.1s airborne
 g.input_action(0)  # buffer 0.12s, expires long before landing
 step(60)
 print("BUFFEREXPIRE: height_after=",g.height," (~0 expected)")
 # 4: slide gates a beam, no-slide gets hit (story mode)
 g.height=0.0; g.velocity=0.0
 g.guard=0
 g.input_action(2)  # slide
 spawn_beam()
 step(3)
 print("SLIDE: slide_time=",g.slide_time," hearts=",g.hearts," (99 = beam dodged)")
 g.slide_time=0.0
 g.guard=0
 spawn_beam()
 step(3)
 print("NOSLIDE: hearts=",g.hearts," (98 = beam hit)")
 # 5: slide is a no-op airborne and on endless modes
 g.height=0.5
 g.input_action(2)
 print("AIRSLIDE: slide_time=",g.slide_time," (0 expected)")
 g.height=0.0
 g.mode="easy"; g.start_level(); g.stop_audio()
 g.spawn_time=9999
 g.input_action(2)
 print("EASYSLIDE: slide_time=",g.slide_time," (0 expected - endless modes have no slide)")
 quit(0)
