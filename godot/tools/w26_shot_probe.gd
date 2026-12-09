extends SceneTree
# Step 98 probe: guardian shot targeting.
# Shot fires from the player (0.3s cooldown), travels at -65; at z <= -18 it
# hits only when the shield is open, fewer than 2 hits this window, and |dx| < 1.2.
# Story L5 max 3 hits, mission phase 2 max 4. boss_hits resets each new open window.
var g
var fails = 0
func check(name, cond):
 print(("PASS " if cond else "FAIL ") + name)
 if not cond: fails += 1
func boot(m = "story", lvl = 5):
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
 g.hearts = 99; g.spawn_time = 9999
 g.lane = 1
 g.player.position.x = g.LANES[1]
 if g.boss != null: g.boss.position.x = g.LANES[1]
func frames(n):
 for i in range(n): g._process(0.05)
func count_shots():
 var n = 0
 for e in g.entities:
  if e.get_meta("kind") == "shot": n += 1
 return n
func _init(): call_deferred("run")
func run():
 # S1: aligned shot while open lands
 await boot("story", 5)
 g.boss_clock = 3.0 # fmod(3.0,4.8)=3.0 >= 2.4 -> open, boss_lane 1
 frames(1)
 check("S1 shield open", g.last_open)
 g.input_action(3)
 frames(7)
 check("S1 hit lands", g.boss_hp == 2 and g.boss_hits == 1)
 check("S1 hit feedback", g.guardian_feedback.begins_with("HIT!"))
 # S2: closed shield blocks the shot
 await boot("story", 5)
 g.boss_clock = 0.5 # closed
 frames(1)
 check("S2 shield closed", not g.last_open)
 g.input_action(3)
 frames(7)
 check("S2 no damage closed", g.boss_hp == 3 and g.guardian_feedback == "Shield closed - wait for green")
 # S3: misaligned while open misses
 await boot("story", 5)
 g.boss_clock = 3.0
 g.lane = 0
 g.player.position.x = g.LANES[0]
 frames(1)
 g.input_action(3)
 frames(7)
 check("S3 miss feedback", g.boss_hp == 3 and g.guardian_feedback == "Missed - align with guardian")
 # S4: two hits per window cap
 await boot("story", 5)
 g.boss_clock = 3.0
 frames(1) # open transition fires here; preset after it so it is not reset
 g.boss_hits = 2
 g.input_action(3)
 frames(7)
 check("S4 capped feedback", g.boss_hp == 3 and g.guardian_feedback == "Two hits landed - wait for green")
 # S5: killing blow starts the finale
 await boot("story", 5)
 g.boss_clock = 3.0
 g.boss_hp = 1
 frames(1)
 g.input_action(3)
 frames(7)
 check("S5 finale begins at zero hp", g.finale)
 # S6: mission guardian has 4 hp
 await boot("mission", 5)
 g.mission_phase = 2
 if g.boss == null: g.boss = g.create_guardian()
 check("S6 mission max hp 4", g.guardian_max_hp() == 4)
 # S7: fire cooldown blocks a second instant shot
 await boot("story", 5)
 g.boss_clock = 3.0
 frames(1)
 g.input_action(3)
 g.input_action(3)
 check("S7 one shot per cooldown", count_shots() == 1 and g.fire_time > 0.0)
 # S8: boss_hits resets when a new window opens
 await boot("story", 5)
 g.boss_clock = 7.14 # closed (fmod 2.34); two frames cross into the open half
 g.boss_hits = 2
 frames(2)
 check("S8 hits reset on new window", g.boss_hits == 0 and g.last_open)
 print("DONE fails=", fails)
 quit(1 if fails > 0 else 0)
