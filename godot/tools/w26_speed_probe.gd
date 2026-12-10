extends SceneTree
# Step 101 probe: speed ramp curve measurement (record-only tuning datum).
# Start speeds: easy 10, normal 14, hard 19, chase 14, story 12 (L4 16, L3 sea exit 7).
# Ramp (easy/normal/hard only): easy +0.2/s cap 23; normal +0.35/s cap 32; hard +0.42/s cap 38.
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
 g.start_level(); g.stop_audio()
 g.hearts = 99; g.spawn_time = 9999
func drive(seconds, dt = 0.25):
 var n = int(round(seconds / dt))
 for i in range(n):
  g._process(dt)
  if g.mode == "chase": g.shadow_gap = 28 # keep the shadow out of the measurement
func _init(): call_deferred("run")
func run():
 var samples = {}
 # S1: start speeds
 for cfg in [["easy",1],["normal",1],["hard",1],["chase",1],["story",1],["story",4]]:
  await boot(cfg[0], cfg[1])
  samples["start_%s_L%d" % [cfg[0], cfg[1]]] = g.speed
 check("S1 start speeds", samples.start_easy_L1 == 10 and samples.start_normal_L1 == 14 and samples.start_hard_L1 == 19 and samples.start_chase_L1 == 14 and samples.start_story_L1 == 12 and samples.start_story_L4 == 16)
 # S2: easy ramp 0.2/s to cap 23 at 65s
 await boot("easy")
 drive(10)
 samples.easy_10s = g.speed
 drive(60) # 70s total, cap reached at 65s
 samples.easy_70s = g.speed
 check("S2 easy ramp and cap", abs(samples.easy_10s - 12.0) < 0.01 and samples.easy_70s == 23.0)
 # S3: normal ramp 0.35/s to cap 32 at ~51.4s
 await boot("normal")
 drive(20)
 samples.normal_20s = g.speed
 drive(35) # 55s total
 samples.normal_55s = g.speed
 check("S3 normal ramp and cap", abs(samples.normal_20s - 21.0) < 0.01 and samples.normal_55s == 32.0)
 # S4: hard ramp 0.42/s to cap 38 at ~45.2s
 await boot("hard")
 drive(10)
 samples.hard_10s = g.speed
 drive(40) # 50s total
 samples.hard_50s = g.speed
 check("S4 hard ramp and cap", abs(samples.hard_10s - 23.2) < 0.01 and samples.hard_50s == 38.0)
 # S5: chase does not ramp
 await boot("chase")
 drive(20)
 samples.chase_20s = g.speed
 check("S5 chase constant 14", samples.chase_20s == 14.0)
 # S6: story does not ramp
 await boot("story", 4)
 drive(20)
 samples.story_l4_20s = g.speed
 check("S6 story L4 constant 16", samples.story_l4_20s == 16.0)
 # S7: L3 sea-exit crossing slows to 7
 await boot("story", 3)
 g.begin_unlock()
 samples.sea_exit_speed = g.speed
 check("S7 sea exit speed 7", samples.sea_exit_speed == 7)
 print("SAMPLES ", JSON.stringify(samples))
 print("DONE fails=", fails)
 quit(1 if fails > 0 else 0)
