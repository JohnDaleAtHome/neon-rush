extends SceneTree
# Step 40 probe: guardian aimed bolt + eclipse ring attack mechanics (story L5).
var g
func _init(): call_deferred("run")
func step(n):
 for i in range(n):
  g.spawn_time = 9999
  g._process(1.0/60.0)
func count_kind(k):
 var n=0
 for e in g.entities: if e.get_meta("kind")==k: n+=1
 return n
func run():
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode="story"; g.level=5; g.pieces=g.PIECES.duplicate(); g.options.sound=false
 g.start_level(); g.stop_audio(); g.rng.seed=223
 g.hearts=99; g.spawn_time=9999
 # Phase 1: aimed bolt - warn then launch into the player's warned lane, hit when grounded
 g.lane = 0; g.player.position.x = g.LANES[0]
 var warned=false
 for i in range(30):
  step(1)
  if g.guardian_aim_event=="warning": warned=true; break
 var launched=false
 for i in range(90):
  step(1)
  if g.guardian_aim_event=="released": launched=true; break
 var bolt_lane = -9
 for e in g.entities:
  if e.get_meta("kind")=="low" and e.get_meta("guardian_aim",false): bolt_lane = e.get_meta("lane")
 print("BOLT: warned=",warned," launched=",launched," bolt_lane=",bolt_lane," (warn lane 0 expected)")
 var h0 = g.hearts
 for i in range(300):
  step(1)
  if g.hearts < h0: break
 print("BOLT hit: hearts ",h0," -> ",g.hearts," (grounded, warned lane)")
 # Phase 2: eclipse ring - telegraph then full-width ring, grounded player is hit
 g.boss_clock = 9.6
 g.guardian_feedback = ""
 var tele=false
 for i in range(30):
  step(1)
  if g.eclipse_ring_event=="telegraph": tele=true; break
 print("RING telegraph: ",tele," fb=[",g.guardian_feedback,"]")
 var ring_spawned=false
 for i in range(120):
  step(1)
  if count_kind("ring")>0: ring_spawned=true; break
 print("RING launch: spawned=",ring_spawned)
 h0 = g.hearts
 g.height = 0.0; g.velocity = 0.0
 for i in range(300):
  g.height = 0.0; g.velocity = 0.0
  step(1)
  if g.hearts < h0: break
 print("RING hit grounded: hearts ",h0," -> ",g.hearts)
 # Phase 3: next ring window (5) - airborne player clears it for +20
 for e in g.entities.duplicate(): g.entities.erase(e); e.queue_free()
 g.boss_clock = 24.0
 g.guardian_feedback=""
 var s0 = int(g.score)
 var cleared=false
 for i in range(400):
  step(1)
  if count_kind("ring")>0 and g.entities.filter(func(e): return e.get_meta("kind")=="ring" and absf(e.position.z)<3.0).size()>0:
   pass
  if count_kind("ring")>0:
   g.height = 0.8; g.velocity = 0.0  # hold the jump while the ring passes
  if g.pickup_feedback=="+20 RING CLEAR": cleared=true; break
 print("RING jump clear: ",cleared," score_delta=",int(g.score)-s0)
 quit(0)
