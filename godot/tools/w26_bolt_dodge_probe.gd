extends SceneTree
# Step 82 probe: guardian bolt dodge window (story L5).
# The bolt locks the player's lane at warn, launches 1.0s later, and travels
# from z=-18 at speed 12 (~1.5s), so warn-to-hit is ~2.5s. This measures how
# late a lane move after the warn still clears the bolt (tuning datum).
var g
var fails = 0
func check(name, cond):
 print(("PASS " if cond else "FAIL ") + name)
 if not cond: fails += 1
func boot():
 if g: g.queue_free()
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode = "story"; g.level = 5
 g.pieces = ["Moon Dew Vial","Silver Lantern","Cinnamon Blossom","Tide Pearl","Eclipse Key"]
 g.options.sound = false
 g.start_level(); g.stop_audio()
 g.hearts = 99; g.spawn_time = 9999
func trial(move_delay: float) -> Dictionary:
 await boot()
 g.boss_clock = 0.1 # window 0: closed, not a ring window
 g.last_open = false
 var warned = false
 var warn_t = 0.0
 var moved = false
 var t = 0.0
 for i in range(60 * 5):
  if warned and not moved and t - warn_t >= move_delay:
   g.input_action(-1) # lane 1 -> 0, away from the locked lane
   moved = true
  g._process(1.0/60.0)
  t += 1.0/60.0
  if not warned and g.guardian_aim_event == "warning":
   warned = true; warn_t = t
  if g.guardian_aim_event == "none" and warned and moved and t - warn_t > 3.0: break
 return {"warned": warned, "hearts": g.hearts, "dodged": g.hearts == 99}
func _init(): call_deferred("run")
func run():
 var results = {}
 for delay in [0.0, 0.5, 1.0, 1.4, 1.8, 2.0, 2.2, 2.4]:
  var r = await trial(delay)
  results[delay] = r
  print("delay=%.1f warned=%s dodged=%s" % [delay, r.warned, r.dodged])
 check("warn fires every trial", results.values().all(func(r): return r.warned))
 check("immediate move dodges", results[0.0].dodged)
 check("1.0s move (at launch) dodges", results[1.0].dodged)
 check("1.8s move dodges", results[1.8].dodged)
 check("2.4s move (bolt ~0.1s out) is too late", not results[2.4].dodged)
 # find the measured cutoff from the sweep
 var latest_dodge = -1.0
 for delay in results:
  if results[delay].dodged: latest_dodge = maxf(latest_dodge, delay)
 print("latest successful dodge delay=", latest_dodge)
 check("cutoff lands between 2.0 and 2.4s", latest_dodge >= 1.8 and latest_dodge <= 2.2)
 print("DONE fails=", fails)
 quit(1 if fails > 0 else 0)
