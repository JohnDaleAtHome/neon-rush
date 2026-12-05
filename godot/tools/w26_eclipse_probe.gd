extends SceneTree
# Step 59 probe: eclipse ring state machine + in-game jump window judgment.
var g
func frames(n):
 for i in range(n): g._process(1.0/60.0)
func ring():
 var r = g.box(Vector3(6.8,0.8,0.9), Vector3(0, 0.4, -1.2), Color("171029"))
 r.set_meta("kind","ring")
 r.set_meta("lane",1)
 r.set_meta("eclipse_ring",true)
 g.entities.append(r)
func run():
 var R = load("res://scripts/eclipse_rings.gd").new()
 # windows 0,1: no rings
 print("U_EARLY: ",R.step(0.016,true,0).event," ",R.step(0.016,true,1).event," (none none)")
 # window 2: telegraph then launch after 1.2s
 var ev = R.step(0.016,true,2)
 print("U_TELEGRAPH: ",ev.event," (telegraph)")
 var launch_at = -1.0
 var t = 0.016
 ev = {"event":"none"}
 for i in range(100):
  ev = R.step(0.016,true,2)
  if ev.event == "launch": launch_at = t; break
  t += 0.016
 print("U_LAUNCH: at=",launch_at,"s (~1.2)")
 # open window cancels telegraph, consumes window
 R.reset()
 R.step(0.016,true,2)
 var ev2 = R.step(0.016,false,2)
 var ev3 = R.step(0.016,true,2)
 print("U_OPEN_CANCELS: ",ev2.event," ",ev3.event," (none none, no launch into firing window)")
 # windows 3,4 no ring; window 5 next
 R.reset()
 print("U_SPACING: ",R.step(0.016,true,3).event," ",R.step(0.016,true,4).event," ",R.step(0.016,true,5).event," (none none telegraph)")
 print("U_INVALID: ",R.step(-1.0,true,2).event," (invalid)")
 # in-game judgment
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode="story"; g.level=5; g.pieces=["Moon Dew Vial","Silver Lantern","Sun Blossom","Tide Pearl","Eclipse Key"]; g.options.sound=false
 g.start_level(); g.stop_audio(); g.rng.seed=223
 g.hearts=99; g.spawn_time=9999
 # grounded: hurt
 var h0 = g.hearts
 ring()
 frames(2)
 print("G_GROUNDED: hearts_delta=",g.hearts - h0," (-1) judged rings left=",g.entities.filter(func(e): return e.get_meta("kind","")=="ring").size())
 # airborne: +20 RING CLEAR, judged once
 var s0 = g.score
 g.height = 1.0
 ring()
 frames(1)
 print("G_AIRBORNE: score_delta=",int(g.score - s0)," feedback='",g.pickup_feedback,"'")
 quit(0)
func _init(): call_deferred("run")
