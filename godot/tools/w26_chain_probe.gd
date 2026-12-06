extends SceneTree
# Step 61 probe: chain bonus window expiry edges.
var g
func frames(n):
 for i in range(n): g._process(1.0/60.0)
func orb_near():
 var o = g.box(Vector3(0.4,0.4,0.4), Vector3(g.player.position.x, 1.0, g.player.position.z), Color("9fd8ff"))
 o.set_meta("kind","orb")
 o.set_meta("lane",1)
 g.entities.append(o)
func run():
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode="normal"; g.level=1; g.pieces=[]; g.options.sound=false
 g.start_level(); g.stop_audio(); g.rng.seed=223
 g.hearts=99; g.spawn_time=9999
 # orb 1 and 2
 orb_near(); frames(1)
 print("ORB1: chain=",g.chain," time=",g.chain_time," (1 4)")
 frames(60)
 orb_near(); frames(1)
 print("ORB2: chain=",g.chain," time=",g.chain_time," (2, refreshed)")
 # let the window lapse
 frames(250)
 print("LAPSE: chain=",g.chain," (0) status='",g.status_label.text,"'")
 # three orbs inside the window -> bonus + magnet
 orb_near(); frames(1)
 frames(30)
 orb_near(); frames(1)
 frames(30)
 var s0 = g.score
 orb_near(); frames(1)
 print("THREE: chain=",g.chain," (0 reset) bonus_total=",g.chain_bonus," magnet=",g.magnet_time," score_includes_+25")
 # magnet not extended if already active
 g.magnet_time = 5.0
 orb_near(); frames(1)
 orb_near(); frames(1)
 orb_near(); frames(1)
 print("MAGNET_NO_EXTEND: magnet=",g.magnet_time," (still 5.0-ish, not 3 or 8)")
 # story mode: orbs give dew, no chain
 g.running=false
 g.mode="story"; g.level=0; g.pieces=[]
 g.start_level(); g.stop_audio()
 g.hearts=99; g.spawn_time=9999
 orb_near(); frames(1)
 print("STORY_NO_CHAIN: chain=",g.chain," (0) dew=",g.dew," (1)")
 quit(0)
func _init(): call_deferred("run")
