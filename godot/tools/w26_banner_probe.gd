extends SceneTree
# Step 84 probe: banner timing edges.
# Mechanics under test (main.gd): start_level sets banner_time 7.0 (banners on) or
# 0.1 (off); the decay block clears message.text when banner_time hits 0, but only
# while running, not paused and not in the unlock sequence; a banner set the same
# frame the old one expires must survive (step-26 regression).
var g
var fails = 0
func check(name, cond):
 print(("PASS " if cond else "FAIL ") + name)
 if not cond: fails += 1
func frames(n):
 for i in range(n): g._process(1.0/60.0)
func boot(m, banners := true, lvl = -1):
 if g: g.queue_free()
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode = m
 g.options.sound = false
 g.options.banners = banners
 if lvl >= 0:
  g.level = lvl
  g.pieces = ["Moon Dew Vial"]
 g.start_level(); g.stop_audio()
 g.hearts = 99; g.spawn_time = 9999
func _init(): call_deferred("run")
func run():
 # S1: banners on - hint shows and clears after ~7s
 await boot("easy", true)
 check("S1 banner set at start", g.banner_time > 6.5 and g.message.text != "")
 frames(60 * 6)
 check("S1 banner still up at 6s", g.message.text != "")
 frames(60 * 2)
 check("S1 banner cleared after 7s", g.message.text == "")
 # S2: banners off - clears within ~0.1s
 await boot("easy", false)
 check("S2 short banner when disabled", g.banner_time <= 0.1)
 frames(30)
 check("S2 message cleared quickly", g.message.text == "")
 # S3: step-26 regression - a banner set the same frame the old one expires survives
 await boot("easy", true)
 g.banner_time = 0.005 # expires inside the next frame
 g.distance = 249.0
 g.collected = 10
 g.run_goal = false
 g.gold_unlocked = false
 # crossing 250m with 10 treats fires the gold banner (3.0s) the same frame the old banner dies
 for i in range(60 * 5):
  g._process(1.0/60.0)
  if g.run_goal: break
 check("S3 gold banner fired", g.run_goal)
 frames(60)
 check("S3 gold banner survives the same-frame clear", "GOLD ACCENTS" in g.message.text)
 # S4: banner does not decay while paused
 await boot("easy", true)
 frames(60 * 2)
 var remaining = g.banner_time
 g.toggle_pause()
 frames(60 * 3)
 check("S4 pause freezes the banner clock", absf(g.banner_time - remaining) < 0.01)
 # resuming intentionally clears the message area (panel covered it); clock resumes from frozen value
 g.toggle_pause()
 check("S4 clock resumes from the frozen value", g.banner_time <= remaining + 0.01)
 # S5: banner does not clear during the unlock sequence
 await boot("story", true, 3)
 g.banner_time = 5.0
 g.message.text = "TIDE PEARL gate"
 g.unlock = true
 frames(60 * 3)
 check("S5 unlock holds the message", g.message.text == "TIDE PEARL gate")
 print("DONE fails=", fails)
 quit(1 if fails > 0 else 0)
