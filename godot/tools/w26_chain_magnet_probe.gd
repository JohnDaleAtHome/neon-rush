extends SceneTree
# Step 79 probe: chain/magnet window interplay (easy/normal/hard/chase only).
# Mechanics under test (main.gd): orb pickup -> chain+1, chain_time=4; chain>=3 ->
# chain=0, +25 score/bonus, magnet_time=3 only if not already active (no refresh);
# chain_time expiry resets chain; magnet widens orb pickup radius to 2.2/3.4.
var g
var fails = 0
func check(name, cond):
 print(("PASS " if cond else "FAIL ") + name)
 if not cond: fails += 1
func frames(n):
 for i in range(n): g._process(1.0/60.0)
func boot(m):
 if g: g.queue_free()
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode = m
 g.options.sound = false
 g.start_level(); g.stop_audio()
 g.hearts = 99; g.spawn_time = 9999
func drop_orb(dx := 0.0):
 var orb = MeshInstance3D.new()
 var shape = SphereMesh.new()
 shape.radius = 0.23; shape.height = 0.35
 orb.mesh = shape
 orb.position = Vector3(g.LANES[g.lane] + dx, 1.0, -3.0)
 g.add_child(orb)
 orb.set_meta("kind", "orb")
 g.entities.append(orb)
func _init(): call_deferred("run")
func run():
 # S1: three orbs inside 4s -> +25, magnet 3s, chain resets
 await boot("chase")
 var score0 = g.score
 drop_orb(); frames(15); drop_orb(); frames(15); drop_orb(); frames(15)
 check("S1 chain of 3 pays 25", int(g.score - score0) >= 25 + 150 and g.chain_bonus == 25)
 check("S1 magnet active 3s", g.magnet_time > 2.5 and g.magnet_time <= 3.0)
 check("S1 chain resets after payout", g.chain == 0)
 # S2: chain expires after 4s without a pickup
 await boot("chase")
 drop_orb(); frames(15); drop_orb(); frames(15)
 check("S2 chain at 2", g.chain == 2)
 frames(60 * 5)
 check("S2 chain expires after 4s idle", g.chain == 0 and g.chain_bonus == 0)
 # S3: magnet does not refresh while active
 await boot("chase")
 g.magnet_time = 2.0
 drop_orb(); frames(15); drop_orb(); frames(15); drop_orb(); frames(15)
 print("S3 magnet_time after chain during active magnet=", g.magnet_time)
 check("S3 chain pays during active magnet", g.chain_bonus == 25)
 check("S3 magnet not refreshed", g.magnet_time < 2.0)
 # S4: magnet widens pickup radius
 await boot("chase")
 g.magnet_time = 3.0
 var c0 = g.collected
 drop_orb(2.0) # beyond normal 1.0 x-radius, inside magnet 3.4
 frames(30)
 check("S4 magnet collects at dx 2.0", g.collected > c0)
 await boot("chase")
 c0 = g.collected
 drop_orb(2.0)
 frames(30)
 check("S4 no magnet: dx 2.0 missed", g.collected == c0)
 # S5: chain does not run in story mode
 await boot("easy") # sanity: easy chains
 drop_orb(); frames(15)
 check("S5 easy chains", g.chain == 1)
 if g: g.queue_free()
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode = "story"; g.level = 1
 g.pieces = ["Moon Dew Vial"]
 g.options.sound = false
 g.start_level(); g.stop_audio()
 g.hearts = 99; g.spawn_time = 9999
 drop_orb(); frames(15)
 check("S5 story does not chain", g.chain == 0)
 # S6: score breakdown reports the chain bonus line
 await boot("chase")
 drop_orb(); frames(15); drop_orb(); frames(15); drop_orb(); frames(15)
 var bd = g.score_breakdown()
 print("S6 breakdown: ", bd)
 check("S6 breakdown includes chain 25", "25 chain" in bd)
 print("DONE fails=", fails)
 quit(1 if fails > 0 else 0)
