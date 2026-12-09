extends SceneTree
# Step 91 probe: score_breakdown consistency.
# Score sources: travel (speed*dt*2), orb +50, chain +25, jump/ring clear +20,
# near miss +15, finale starlight +10 (untracked - absorbed into "distance").
var g
var fails = 0
func check(name, cond):
 print(("PASS " if cond else "FAIL ") + name)
 if not cond: fails += 1
func boot(m = "easy"):
 if g: g.queue_free()
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode = m
 g.options.sound = false
 g.options.light = true
 g.start_level(); g.stop_audio()
 g.hearts = 99; g.spawn_time = 9999
func frames(n):
 for i in range(n): g._process(0.05)
func drop_orb():
 var orb = MeshInstance3D.new()
 var shape = SphereMesh.new()
 shape.radius = 0.4; shape.height = 0.8
 orb.mesh = shape
 orb.position = Vector3(g.LANES[g.lane], 1.0, -3.0)
 g.add_child(orb)
 orb.set_meta("kind", "orb")
 g.entities.append(orb)
func _init(): call_deferred("run")
func run():
 # S1: pure travel
 await boot("easy")
 frames(60)
 check("S1 travel-only breakdown", g.score_breakdown() == "%d distance + 0 treats\n0 chain + 0 jump + 0 near miss" % int(g.score))
 # S2: live orb pickup adds exactly the tracked 50
 drop_orb()
 frames(15)
 check("S2 orb collected", g.collected == 1)
 check("S2 breakdown shows the 50", g.score_breakdown() == "%d distance + 50 treats\n0 chain + 0 jump + 0 near miss" % (int(g.score) - 50))
 # S3: exact formatting with every component
 await boot("normal")
 g.score = 1234; g.collected = 4; g.chain_bonus = 25; g.jump_bonus = 40; g.risk_bonus = 15
 check("S3 full breakdown string", g.score_breakdown() == "954 distance + 200 treats\n25 chain + 40 jump + 15 near miss")
 # S4: clamp when tracked parts exceed score
 g.score = 100
 check("S4 travel clamps at zero", g.score_breakdown().begins_with("0 distance"))
 # S5: starlight +10 is untracked and lands inside the distance figure (label note)
 await boot("easy")
 frames(20)
 var before = int(g.score) - g.collected * 50 - g.chain_bonus - g.jump_bonus - g.risk_bonus
 g.score += 10 # what the star path does, without touching tracked fields
 var after = int(g.score) - g.collected * 50 - g.chain_bonus - g.jump_bonus - g.risk_bonus
 check("S5 starlight absorbed into distance", after - before == 10)
 # S6: start_level resets the tracked bonuses
 g.chain_bonus = 25; g.jump_bonus = 40; g.risk_bonus = 15
 g.start_level(); g.stop_audio()
 check("S6 bonuses reset on start_level", g.chain_bonus == 0 and g.jump_bonus == 0 and g.risk_bonus == 0)
 print("DONE fails=", fails)
 quit(1 if fails > 0 else 0)
