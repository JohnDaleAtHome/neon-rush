extends SceneTree
# Step 80 probe: near-miss scoring window (tall hazards, easy/normal/hard/chase).
# Mechanics under test (main.gd): a tall hazard marks near_seen while |z|<2.2 and
# dx in [1.0,1.8); it pays +15 once at z>=1.1 if near_seen, dx>=1.0, grounded
# (height<0.65) and guard<=0. Full lane dodges (dx 2.2) and hits do not count.
var g
var fails = 0
func check(name, cond):
 print(("PASS " if cond else "FAIL ") + name)
 if not cond: fails += 1
func frames(n, hold_x = null):
 for i in range(n):
  if hold_x != null: g.player.position.x = hold_x
  g._process(1.0/60.0)
func boot(m, lvl = -1):
 if g: g.queue_free()
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode = m
 if lvl >= 0:
  g.level = lvl
  g.pieces = ["Moon Dew Vial"]
 g.options.sound = false
 g.start_level(); g.stop_audio()
 g.hearts = 99; g.spawn_time = 9999
func drop_tall(lane_x: float, z := -5.0):
 var h = MeshInstance3D.new()
 var mesh = BoxMesh.new()
 mesh.size = Vector3(1.4, 2.5, 1.2)
 h.mesh = mesh
 h.position = Vector3(lane_x, 1.25, z)
 g.add_child(h)
 h.set_meta("kind", "tall")
 h.set_meta("lane", 0)
 g.entities.append(h)
 return h
func _init(): call_deferred("run")
func run():
 # S1: same-lane tall hazard hits, no near-miss pay
 await boot("chase")
 var r0 = g.risk_bonus
 drop_tall(g.LANES[1])
 frames(30)
 check("S1 same lane is a hit, not a near miss", g.risk_bonus == r0 and g.hearts < 99)
 # S2: full lane dodge (dx 2.2) does not count
 await boot("chase")
 r0 = g.risk_bonus
 drop_tall(g.LANES[0]) # player in lane 1: dx 2.2
 frames(30)
 check("S2 full dodge pays nothing", g.risk_bonus == r0 and g.hearts == 99)
 # S3: mid-transition graze (dx 1.0) pays +15 once
 await boot("chase")
 r0 = g.risk_bonus
 drop_tall(g.LANES[0])
 frames(30, g.LANES[0] + 1.0) # hold dx exactly 1.0, grounded
 print("S3 risk_bonus=", g.risk_bonus - r0)
 check("S3 graze pays 15", g.risk_bonus - r0 == 15 and g.hearts == 99)
 # S4: boundaries - dx 1.8 and dx 0.9 do not mark. NB the in-frame lerp moves the
 # held x toward the lane target (factor 0.8), so the hold value is pre-lerp:
 # post-lerp dx = 0.8 * hold-dx when holding toward the adjacent lane.
 await boot("chase")
 r0 = g.risk_bonus
 drop_tall(g.LANES[0])
 frames(30, g.LANES[0] + 1.8)
 check("S4 dx 1.8 excluded", g.risk_bonus == r0)
 await boot("chase")
 r0 = g.risk_bonus
 drop_tall(g.LANES[0])
 frames(30, (g.LANES[0] + 0.9) / 0.8) # post-lerp dx = 0.9
 check("S4 dx 0.9 is a hit, not a near miss", g.risk_bonus == r0 and g.hearts < 99)
 # S5: airborne graze does not pay (must be grounded)
 await boot("chase")
 r0 = g.risk_bonus
 drop_tall(g.LANES[0], -6.0)
 g.velocity = 9.0 # jump
 for i in range(45):
  g.player.position.x = g.LANES[0] + 1.2
  g._process(1.0/60.0)
 check("S5 airborne graze unpaid", g.risk_bonus == r0)
 # S6: story mode has no near-miss scoring
 await boot("story", 1)
 r0 = g.risk_bonus
 drop_tall(g.LANES[0])
 frames(30, g.LANES[0] + 1.2)
 check("S6 story pays no near miss", g.risk_bonus == r0)
 print("DONE fails=", fails)
 quit(1 if fails > 0 else 0)
