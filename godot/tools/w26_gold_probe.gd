extends SceneTree
# Step 94 probe: gold unlock flow.
# Non-story/mission/daily: distance >= 250 and collected >= 10 -> run_goal,
# gold_unlocked, options.gold persisted, GOLD ACCENTS banner (3.0s), fires once.
var g
var fails = 0
func check(name, cond):
 print(("PASS " if cond else "FAIL ") + name)
 if not cond: fails += 1
func boot(m = "easy", lvl = 1):
 if g: g.queue_free()
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode = m
 g.level = lvl
 g.options.sound = false
 g.options.light = true
 g.options.gold = false
 g.gold_unlocked = false
 g.start_level(); g.stop_audio()
 g.hearts = 99; g.spawn_time = 9999
func _init(): call_deferred("run")
func run():
 # S1: crossing both thresholds unlocks gold
 await boot("easy")
 g.distance = 249.8; g.collected = 10
 g._process(0.05)
 check("S1 gold unlocked", g.run_goal and g.gold_unlocked and g.options.gold)
 check("S1 banner and message", g.banner_time > 2.9 and g.banner_time <= 3.0 and g.message.text == "GOLD ACCENTS UNLOCKED - 250m + 10 treats") # banner decays within the arming frame
 # S2: fires exactly once (banner decays, is not re-armed)
 g._process(0.5)
 check("S2 not re-armed", g.banner_time < 2.6)
 # S3: distance without the treats is not enough
 await boot("normal")
 g.distance = 249.8; g.collected = 9
 g._process(0.05)
 check("S3 nine treats no unlock", not g.run_goal and not g.options.gold)
 # S4: treats without the distance is not enough
 g.distance = 100.0; g.collected = 10
 g._process(0.05)
 check("S4 short distance no unlock", not g.run_goal and not g.options.gold)
 # S5: story is excluded even past both thresholds
 await boot("story", 1)
 g.distance = 249.8; g.collected = 10
 g._process(0.05)
 check("S5 story excluded", not g.run_goal and not g.options.gold)
 # S6: daily and mission are excluded
 await boot("daily")
 g.distance = 249.8; g.collected = 10
 g._process(0.05)
 check("S6 daily excluded", not g.run_goal and not g.options.gold)
 await boot("mission")
 g.distance = 249.8; g.collected = 10
 g._process(0.05)
 check("S6 mission excluded", not g.run_goal and not g.options.gold)
 # S7: chase mode does unlock (it is an endless mode)
 await boot("chase")
 g.distance = 249.8; g.collected = 10
 g._process(0.05)
 check("S7 chase unlocks gold", g.run_goal and g.options.gold)
 print("DONE fails=", fails)
 quit(1 if fails > 0 else 0)
