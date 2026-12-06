extends SceneTree
# Step 62 probe: risk_bonus near-miss scoring edges.
var g
func frames(n):
 for i in range(n): g._process(1.0/60.0)
func tall(x, z):
 var t = g.box(Vector3(0.8,2.6,0.8), Vector3(x, 1.3, z), Color("b84569"))
 t.set_meta("kind","tall")
 t.set_meta("lane",1)
 g.entities.append(t)
 return t
func boot():
 g.mode="normal"; g.level=1; g.pieces=[]; g.options.sound=false
 g.start_level(); g.stop_audio(); g.rng.seed=223
 g.hearts=99; g.spawn_time=9999
 g.lane = 1
func run():
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 boot()
 # near pass: hazard at lane 2 (x=2.2), player mid-dodge at x=0.8 -> dx=1.4 in [1.0,1.8)
 var s0 = g.score
 var t1 = tall(2.2, -0.5)
 g.player.position.x = 0.8
 frames(1)
 print("NEAR: z=",t1.position.z," near_seen=",t1.get_meta("near_seen",false))
 frames(10)
 print("PAID: score_delta=",int(g.score - s0)," (15) risk=",g.risk_bonus," feedback='",g.pickup_feedback,"'")
 # paid once: rewind same hazard past z again is impossible (erased later), so confirm flag
 print("PAID_ONCE: near_paid=",t1.get_meta("near_paid",false))
 # full dodge (dx=2.2): no near
 boot()
 s0 = g.score
 var t2 = tall(2.2, -0.5)
 g.player.position.x = 0.0
 frames(12)
 print("FULL_DODGE: score_delta=",int(g.score - s0)," (0) near_seen=",t2.get_meta("near_seen",false))
 # too-close-but-same-lane would be a hit; check guard blocks payment
 boot()
 g.guard = 1.0
 s0 = g.score
 var t3 = tall(2.2, -0.5)
 g.player.position.x = 0.8
 frames(12)
 print("GUARD_BLOCKS: score_delta=",int(g.score - s0)," (0)")
 # airborne: no pay
 boot()
 s0 = g.score
 var t4 = tall(2.2, -0.5)
 g.player.position.x = 0.8
 g.height = 1.0
 frames(12)
 print("AIRBORNE: score_delta=",int(g.score - s0)," (0)")
 # story mode excluded
 boot()
 g.mode = "story"; g.start_level(); g.stop_audio(); g.hearts=99; g.spawn_time=9999
 s0 = g.score
 var t5 = tall(2.2, -0.5)
 g.player.position.x = 0.8
 frames(12)
 print("STORY_EXCLUDED: score_delta=",int(g.score - s0)," (0)")
 quit(0)
func _init(): call_deferred("run")
