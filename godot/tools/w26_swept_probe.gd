extends SceneTree
# Step 66 probe: swept-contact fallback for high-speed tunneling (skipped_contact.gd).
var g
var SC
func frames(n, dt=1.0/60.0):
 for i in range(n): g._process(dt)
func run():
 SC = load("res://scripts/skipped_contact.gd")
 # unit: skipped band detection
 print("U_SKIP1: ",SC.skipped(-2.0, 2.0, 1.1)," (true, band crossed)")
 print("U_SKIP2: ",SC.skipped(-2.0, 0.0, 1.1)," (false, not past +r)")
 print("U_SKIP3: ",SC.skipped(2.0, -2.0, 1.1)," (false, wrong direction)")
 print("U_SKIP4: ",SC.skipped(-1.0, 1.0, 1.1)," (false, inside band)")
 # unit: evaluate
 var c = SC.evaluate("low", -2.0, 2.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.016, false)
 print("U_LOW_GROUND: contact=",c.contact," (true)")
 c = SC.evaluate("low", -2.0, 2.0, 0.0, 0.0, 1.0, 1.0, 0.0, 0.016, false)
 print("U_LOW_AIR: contact=",c.contact," jump=",c.jump," (false true)")
 c = SC.evaluate("orb", -3.0, 3.0, 2.5, 2.5, 1.0, 1.0, 0.0, 0.016, false)
 print("U_ORB_NOMAGNET_DX25: contact=",c.contact," (false)")
 c = SC.evaluate("orb", -3.0, 3.0, 2.5, 2.5, 1.0, 1.0, 0.0, 0.016, true)
 print("U_ORB_MAGNET_DX25: contact=",c.contact," (true)")
 # in-game
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode="hard"; g.level=1; g.pieces=[]; g.options.sound=false
 g.start_level(); g.stop_audio(); g.rng.seed=223
 g.hearts=99; g.spawn_time=9999
 g.lane = 1
 # baseline normal speed: endpoint collection works
 var c0 = g.collected
 var o = g.box(Vector3(0.4,0.4,0.4), Vector3(0, 1.0, -0.5), Color("9fd8ff"))
 o.set_meta("kind","orb"); o.set_meta("lane",1)
 g.entities.append(o)
 frames(2)
 print("G_BASE_ORB: collected_delta=",g.collected - c0," (1)")
 # lag-spike tunneling (dt 0.1 at capped speed 38 -> 3.8/frame > 2.2 band): orb swept
 g.speed = 38
 c0 = g.collected
 var o2 = g.box(Vector3(0.4,0.4,0.4), Vector3(0, 1.0, -2.0), Color("9fd8ff"))
 o2.set_meta("kind","orb"); o2.set_meta("lane",1)
 g.entities.append(o2)
 frames(1, 0.1)
 print("G_FAST_ORB: collected_delta=",g.collected - c0," (1, swept)")
 # lag spike: low hazard grounded hurts
 var h0 = g.hearts
 var t1 = g.box(Vector3(0.8,0.6,0.8), Vector3(0, 0.3, -2.0), Color("e4a35b"))
 t1.set_meta("kind","low"); t1.set_meta("lane",1)
 g.entities.append(t1)
 g.height = 0.0
 var dbg = SC.evaluate("low", -2.0, 1.8, 0.0, 0.0, 0.0, 0.0, 0.0, 0.1, false)
 print("DBG_EVAL: contact=",dbg.contact," guard=",g.guard," slide=",g.slide_time)
 frames(1, 0.1)
 print("G_FAST_LOW_GROUND: running=",g.running," (false - one-hit endless ended the run) action='",g.action.text,"'")
 # lag spike: low hazard airborne -> swept jump clear, no hurt (fresh run)
 g.mode="hard"; g.level=1; g.pieces=[]; g.options.sound=false
 g.start_level(); g.stop_audio(); g.rng.seed=223
 g.hearts=99; g.spawn_time=9999; g.speed=38
 h0 = g.hearts
 var s0 = g.score
 var t2 = g.box(Vector3(0.8,0.6,0.8), Vector3(0, 0.3, -2.0), Color("e4a35b"))
 t2.set_meta("kind","low"); t2.set_meta("lane",1)
 g.entities.append(t2)
 g.height = 1.0; g.velocity = 0.0
 frames(1, 0.1)
 print("G_FAST_LOW_AIR: running=",g.running," (true) jump_clear_meta=",t2.get_meta("jump_clear",false)," score_delta=",int(g.score-s0))
 quit(0)
func _init(): call_deferred("run")
