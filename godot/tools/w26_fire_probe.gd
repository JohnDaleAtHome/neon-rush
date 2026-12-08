extends SceneTree
# Step 83 probe: fire/shot cooldown and bolt travel (guardian combat).
# Mechanics under test (main.gd): FIRE only in guardian combat with fire_time<=0
# (cooldown 0.3s); shot spawns at the player, travels -65 m/s to the z=-18
# judgment line (~0.26s); aligned shot into an open shield hits (max 2 per
# window); closed shield or misalignment is a miss with its own feedback.
var g
var fails = 0
func check(name, cond):
 print(("PASS " if cond else "FAIL ") + name)
 if not cond: fails += 1
func frames(n):
 for i in range(n): g._process(1.0/60.0)
func boot(lvl):
 if g: g.queue_free()
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode = "story"; g.level = lvl
 g.pieces = ["Moon Dew Vial","Silver Lantern","Cinnamon Blossom","Tide Pearl","Eclipse Key"]
 g.options.sound = false
 g.start_level(); g.stop_audio()
 g.hearts = 99; g.spawn_time = 9999
func shots():
 var n = 0
 for item in g.entities:
  if item.has_meta("kind") and item.get_meta("kind") == "shot": n += 1
 return n
func _init(): call_deferred("run")
func run():
 # S1: fire does nothing outside guardian combat
 await boot(1)
 g.input_action(3)
 check("S1 no shot outside guardian combat", shots() == 0 and g.fire_time <= 0.0)
 # S2: cooldown - first shot fires, immediate second blocked, after 0.3s fires
 await boot(5)
 g.input_action(3)
 check("S2 shot spawned", shots() == 1 and g.fire_time > 0.0)
 frames(5) # 0.08s: shot still in flight, cooldown active
 var n_mid = shots()
 g.input_action(3)
 check("S2 second fire blocked by cooldown", shots() <= n_mid)
 for i in range(60):
  g._process(1.0/60.0)
  if shots() == 0 and g.fire_time <= 0: break # cooldown (0.3s) outlasts travel (0.26s)
 g.input_action(3)
 check("S2 fire works after cooldown and travel", shots() == 1)
 # S3: travel time to the judgment line ~0.26s (17m at 65 m/s)
 await boot(5)
 g.input_action(3)
 var travel = -1.0
 for i in range(60):
  g._process(1.0/60.0)
  if shots() == 0: travel = (i + 1) / 60.0; break
 print("S3 travel_s=", travel)
 check("S3 travel about 0.26s", travel >= 0.24 and travel <= 0.30)
 # S4: aligned shot into an open shield hits
 await boot(5)
 g.last_open = true
 g.boss_hits = 0
 g.boss.position.x = g.LANES[1]
 g.lane = 1
 g.player.position.x = g.LANES[1]
 var hp0 = g.boss_hp
 g.input_action(3)
 for i in range(30):
  g.boss_clock = 3.0 # hold the shield window open: last_open = fmod(boss_clock,4.8) >= 2.4
  g.boss.position.x = g.LANES[1]
  g.player.position.x = g.LANES[1]
  g._process(1.0/60.0)
 print("S4 fb=", g.guardian_feedback, " hits=", g.boss_hits, " hp=", g.boss_hp)
 check("S4 aligned open shot hits", g.boss_hp == hp0 - 1 and g.boss_hits == 1)
 check("S4 hit feedback", g.guardian_feedback.begins_with("HIT!"))
 # S5: closed shield blocks the shot
 await boot(5)
 g.last_open = false
 g.boss.position.x = g.LANES[1]
 g.lane = 1
 g.player.position.x = g.LANES[1]
 hp0 = g.boss_hp
 g.input_action(3)
 for i in range(30):
  g.boss_clock = 1.0 # hold the shield closed
  g.boss.position.x = g.LANES[1]
  g.player.position.x = g.LANES[1]
  g._process(1.0/60.0)
 check("S5 closed shield blocks", g.boss_hp == hp0 and g.boss_hits == 0)
 check("S5 closed feedback", g.guardian_feedback == "Shield closed - wait for green")
 # S6: misaligned shot into an open shield misses
 await boot(5)
 g.last_open = true
 g.boss.position.x = g.LANES[2]
 g.lane = 0
 g.player.position.x = g.LANES[0]
 hp0 = g.boss_hp
 g.input_action(3)
 for i in range(30):
  g.boss_clock = 3.0
  g.boss.position.x = g.LANES[2]
  g.player.position.x = g.LANES[0]
  g._process(1.0/60.0)
 print("S6 fb=", g.guardian_feedback)
 check("S6 misaligned open shot misses", g.boss_hp == hp0)
 check("S6 miss feedback", g.guardian_feedback == "Missed - align with guardian")
 # S7: two hits banked -> further open shots do no damage
 await boot(5)
 g.last_open = true
 g.boss_hits = 2
 g.boss.position.x = g.LANES[1]
 g.lane = 1
 g.player.position.x = g.LANES[1]
 hp0 = g.boss_hp
 g.input_action(3)
 for i in range(30):
  g.boss_clock = 3.0
  g.boss_hits = 2
  g.boss.position.x = g.LANES[1]
  g.player.position.x = g.LANES[1]
  g._process(1.0/60.0)
 print("S7 fb=", g.guardian_feedback)
 check("S7 two-hit cap holds", g.boss_hp == hp0)
 check("S7 cap feedback", g.guardian_feedback == "Two hits landed - wait for green")
 print("DONE fails=", fails)
 quit(1 if fails > 0 else 0)
