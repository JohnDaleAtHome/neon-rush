extends SceneTree
# Step 38 probe: chain/magnet/shield powerup flow on easy mode.
var g
func _init(): call_deferred("run")
func step(n):
 for i in range(n):
  g.spawn_time = 9999
  g._process(1.0/60.0)
func spawn_orb(xoff):
 var orb = g.box(Vector3(0.3,0.3,0.3), Vector3(g.player.position.x + xoff, 0.9, 0.5), Color("9fd8ff"))
 orb.set_meta("kind","orb"); orb.set_meta("lane",1)
 g.entities.append(orb)
func run():
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode="easy"; g.options.sound=false
 g.start_level(); g.stop_audio(); g.rng.seed=223
 g.spawn_time=9999
 # 1: chain of 3 -> +25 bonus and magnet
 var s0 = int(g.score)
 for j in range(3): spawn_orb(0.0); step(2)
 print("CHAIN: chain=",g.chain," magnet=",g.magnet_time," score_delta=",int(g.score)-s0," (3x50+25=175 expected)")
 # 2: magnet wide pickup: orb one full lane off (2.2) is collected with magnet
 var c0 = g.collected
 spawn_orb(2.2)
 step(2)
 print("MAGNET: collected_delta=",g.collected-c0," (1 expected with magnet)")
 # 3: without magnet the same offset orb is NOT collected
 g.magnet_time = 0.0
 c0 = g.collected
 spawn_orb(2.2)
 step(2)
 print("NOMAGNET: collected_delta=",g.collected-c0," (0 expected)")
 # 4: chain expiry: 1 pickup, wait past 4s window, 2 pickups -> no bonus
 g.chain = 0; g.chain_time = 0
 spawn_orb(0.0); step(2)
 step(60*5)
 s0 = int(g.score)
 spawn_orb(0.0); step(2)
 spawn_orb(0.0); step(2)
 print("EXPIRY: chain=",g.chain," score_delta=",int(g.score)-s0," (2x50=100 expected, no +25)")
 # 5: shield natural spawn after 12s
 g.shield_time = 0.2
 step(30)
 var has_shield_ent = false
 for e in g.entities: if e.get_meta("kind")=="shield": has_shield_ent=true
 print("SHIELDSPAWN: entity=",has_shield_ent)
 # 6: shield pickup blocks the next hit
 g.shield = true
 g.guard = 0
 var running0 = g.running
 g.hurt()
 print("SHIELDHIT: shield=",g.shield," running=",g.running," was_running=",running0," status=[",g.status_label.text,"]")
 # 7: unshielded hit on easy ends the run with the beat
 g.guard = 0
 g.hurt()
 print("FATAL: running=",g.running," beat=",g.message.text.find("RUN COMPLETE")>=0 or g.message.text.find("Jump low blocks")>=0)
 quit(0)
