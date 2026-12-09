extends SceneTree
# Step 89 probe: unlock sequence timing + daily goal/seed.
# update_unlock: gated by unlock && running && !paused; 5s crossing; L0 hop at 1.4s;
# level advance at 5s (piece, record, checkpoint, start_level); sea-exit label on L3.
# Daily: rng seeded from the date; 300m goal stamps daily_last_date and ends the run.
var g
var fails = 0
func check(name, cond):
 print(("PASS " if cond else "FAIL ") + name)
 if not cond: fails += 1
func boot(m = "story", lvl = 0):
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
 g.stats.clear(); g.history.clear()
 g.totals = {"runs":0,"distance":0,"treats":0,"seconds":0}
func _init(): call_deferred("run")
func run():
 # S1: update_unlock gating
 await boot("story", 1)
 g.update_unlock(1.0)
 check("S1 no accumulation before unlock", g.unlock_time == 0.0)
 g.begin_unlock()
 var t0 = g.unlock_time
 g.running = false
 g.update_unlock(0.5)
 check("S1 frozen when not running", g.unlock_time == t0)
 g.running = true; g.paused = true
 g.update_unlock(0.5)
 check("S1 frozen while paused", g.unlock_time == t0)
 g.paused = false
 # S2: crossing progress label (bridge levels)
 g.update_unlock(2.5)
 g.update_hud()
 check("S2 crossing label at 50%", "BRIDGE CROSSING 50%" in g.progress_label.text)
 # S3: L0 launch-pad hop at 1.4s
 await boot("story", 0)
 g.begin_unlock()
 var max_v = 0.0
 for i in range(30):
  g.update_unlock(0.1)
  max_v = maxf(max_v, g.velocity)
 check("S3 hop velocity peaks near 13", max_v > 10.0 and max_v <= 13.0)
 # S4: 5s crossing completes the level
 await boot("story", 2)
 g.begin_unlock()
 for i in range(52): g.update_unlock(0.1)
 check("S4 level advanced", g.level == 3)
 check("S4 piece granted", g.pieces.size() == 3)
 check("S4 attempt recorded as level complete", int(g.stats.story.runs) == 1 and g.history[0].get("outcome") == "level complete")
 check("S4 next level starts fresh", not g.unlock and g.story_line == "Where the sky meets the water.")
 # S5: sea-exit crossing label on L3
 await boot("story", 3)
 g.begin_unlock()
 g.update_unlock(2.5)
 g.update_hud()
 check("S5 tide pearl label", "TIDE PEARL FOUND - CROSSING 50%" in g.progress_label.text)
 # S6: L4 advance lands on the guardian level with all pieces
 await boot("story", 4)
 g.begin_unlock()
 for i in range(52): g.update_unlock(0.1)
 check("S6 level 5 reached", g.level == 5)
 check("S6 all five pieces held", g.pieces.size() == 5)
 check("S6 guardian present", g.boss != null)
 # S7: daily seed is date-derived and stable within a day
 await boot("daily")
 check("S7 rng seeded from date", g.rng.seed == g.daily_seed())
 # S8: daily goal stamps the date and ends the run
 g.distance = 299.0
 g._process(0.5)
 check("S8 daily goal ends the run", not g.running and g.panel.visible)
 check("S8 daily message", "Daily ritual cleared" in g.message.text)
 check("S8 last date stamped", g.stats.get("daily_last_date") == g.daily_date())
 print("DONE fails=", fails)
 quit(1 if fails > 0 else 0)
