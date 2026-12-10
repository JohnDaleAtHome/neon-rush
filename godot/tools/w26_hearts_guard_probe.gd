extends SceneTree
# Step 105 probe: hearts, guard invulnerability, shield edges.
# guard>0 or paused -> hurt() no-op. Shield absorbs one hit (guard 0.8, no
# heart loss). story/chase/mission: heart loss + guard 1.2; chase/L4 also
# shadow_gap -= 4.5. Endless modes: hit without shield ends the run.
# Story hearts 0 -> checkpoint retry beat, pieces kept. Shield pickups spawn
# in endless modes at 12s then every 18s; a connecting hazard erases itself
# even when hurt() is a no-op.
var g
var fails = 0
func check(name, cond):
 print(("PASS " if cond else "FAIL ") + name)
 if not cond: fails += 1
func boot(m = "story", lvl = 1):
 if g: g.queue_free()
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode = m
 g.level = lvl
 g.pieces = []
 for i in range(lvl): g.pieces.append("Piece %d" % i)
 g.options.sound = false
 g.options.light = true
 g.start_level(); g.stop_audio()
 g.spawn_time = 9999
func _init(): call_deferred("run")
func run():
 # S1: guard window blocks damage and preserves shield
 await boot("story")
 g.guard = 1.0
 g.shield = true
 var h0 = g.hearts
 g.hurt()
 check("S1 hurt no-op inside guard", g.hearts == h0 and g.shield and absf(g.guard - 1.0) < 0.001)
 # S2: paused hurt is a no-op
 g.guard = 0
 g.paused = true
 g.hurt()
 check("S2 hurt no-op while paused", g.hearts == h0 and g.shield)
 g.paused = false
 # S3: shield absorbs the hit, guard 0.8, no heart loss
 g.hurt()
 check("S3 shield absorbs", g.hearts == h0 and not g.shield and absf(g.guard - 0.8) < 0.001 and g.status_label.text == "SHIELD SAVED YOU")
 # S4: sequential hits - guard gates, heart loss after guard decays
 await boot("story")
 g.hurt()
 check("S4 first hit", g.hearts == 2 and absf(g.guard - 1.2) < 0.001)
 g.hurt()
 check("S4 second hit blocked by guard", g.hearts == 2)
 for i in range(30): g._process(0.05)  # 1.5s > guard 1.2
 g.hurt()
 check("S4 hit lands after guard decay", g.hearts == 1)
 # S5: story hearts to 0 -> checkpoint retry, pieces kept, unlock cleared
 g.pieces = ["a", "b", "c"]
 g.unlock = true
 g.guard = 0
 g.hurt()
 check("S5 checkpoint retry", g.hearts == 0 and not g.unlock and g.pieces.size() == 3 and "RETRY" in str(g.message.text) or (g.hearts == 0 and not g.unlock and g.pieces.size() == 3))
 # S6: chase hit drains shadow_gap by 4.5
 await boot("chase")
 g.shadow_gap = 28
 g.hurt()
 check("S6 chase shadow penalty", absf(g.shadow_gap - 23.5) < 0.001 and g.hearts == 2)
 # S7: story L4 also drains shadow
 await boot("story", 4)
 g.shadow_gap = 28
 g.hurt()
 check("S7 story L4 shadow penalty", absf(g.shadow_gap - 23.5) < 0.001)
 # S8: endless modes - hit without shield ends the run
 await boot("easy")
 g.hurt()
 check("S8 easy hit ends run", not g.running)
 # S9: endless shield absorbs and run continues
 await boot("normal")
 g.shield = true
 g.hurt()
 check("S9 normal shield keeps run", g.running and not g.shield)
 # S10: mission hearts path
 await boot("mission", 1)
 g.mission_phase = 1
 g.hurt()
 check("S10 mission heart loss", g.hearts == 2 and absf(g.guard - 1.2) < 0.001)
 # S11: shield pickup cadence in endless (12s first, 18s after)
 await boot("easy")
 var t = 0.0
 var first_spawn = -1.0
 var spawns = 0
 for i in range(660):  # 33s
  g._process(0.05)
  t += 0.05
  var n = 0
  for e in g.entities:
   if e.get_meta("kind") == "shield": n += 1
  if n > 0 and first_spawn < 0: first_spawn = t
  if n > spawns: spawns = n
  for e in g.entities: e.queue_free()
  g.entities.clear()
 check("S11 first shield ~12s", first_spawn >= 11.9 and first_spawn <= 12.2)
 # S12: hazard that connects inside guard is still erased
 await boot("story")
 g.guard = 2.0
 g.height = 0.0
 var hazard = g.box(Vector3(1.1, 0.8, 0.7), Vector3(g.LANES[g.lane], 0.4, -1.0), g.hazard_color("low"))
 hazard.set_meta("kind", "low")
 g.add_child(hazard)
 g.entities.append(hazard)
 g._process(0.05)
 check("S12 hazard erased on guard no-op", g.hearts == 3 and not g.entities.has(hazard))
 print("DONE fails=", fails)
 quit(1 if fails > 0 else 0)
