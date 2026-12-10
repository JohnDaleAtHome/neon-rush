extends SceneTree
# Step 103 probe: guardian bolt lane lock.
# Unit (guardian_aim): warn once per closed window at the player's lane; the
# lane locks at warn - moving afterwards does not retarget; launch at 1.0s
# (0.7s under the l5_intense flag); an opened shield consumes the window.
# Integration (story L5): the bolt spawns on the locked lane after the player moves.
var g
var fails = 0
func check(name, cond):
 print(("PASS " if cond else "FAIL ") + name)
 if not cond: fails += 1
var aim
func _init(): call_deferred("run")
func run():
 var AimScript = load("res://scripts/guardian_aim.gd")
 # S1: warn once at the player's lane
 aim = AimScript.new()
 var e = aim.step(0.05, true, 3, 1)
 check("S1 warn at player lane", e.event == "warn" and e.lane == 1)
 check("S1 no second warn", aim.step(0.05, true, 3, 1).event == "none")
 # S2: lane locked - moving does not retarget
 e = {"event":"none"}
 for i in range(20):
  e = aim.step(0.05, true, 3, 2) # player now in lane 2
  if e.event == "launch": break
 check("S2 launch uses locked lane", e.event == "launch" and e.lane == 1)
 # S3: default launch at 1.0s of warning
 aim = AimScript.new()
 aim.step(0.05, true, 0, 0)
 var t = 0.05
 e = {"event":"none"}
 while t < 1.2:
  e = aim.step(0.05, true, 0, 0)
  t += 0.05
  if e.event == "launch": break
 check("S3 launch at ~1.0s", e.event == "launch" and t >= 1.0 and t < 1.15)
 # S4: opened shield consumes the window
 aim = AimScript.new()
 aim.step(0.05, true, 1, 2) # warn
 aim.step(0.05, false, 1, 2) # shield opens mid-window
 e = aim.step(0.05, true, 1, 2) # closes again, same window id
 check("S4 open consumes window", e.event == "none")
 # S5: next window warns fresh
 e = aim.step(0.05, true, 2, 0)
 check("S5 new window warns", e.event == "warn" and e.lane == 0)
 # S6: invalid inputs rejected
 check("S6 invalid rejected", aim.step(-1.0, true, 2, 0).event == "invalid" and aim.step(0.05, true, 2, 5).event == "invalid")
 # S7: intense variant knob shortens to 0.7s
 aim = AimScript.new()
 aim.warning_seconds = 0.7
 aim.step(0.05, true, 0, 1)
 t = 0.05
 e = {"event":"none"}
 while t < 0.95:
  e = aim.step(0.05, true, 0, 1)
  t += 0.05
  if e.event == "launch": break
 check("S7 intense launch at ~0.7s", e.event == "launch" and t >= 0.7 and t < 0.85)
 # S8 integration: bolt spawns on the locked lane after the player moves
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode = "story"; g.level = 5
 g.pieces = []
 for i in range(5): g.pieces.append("Piece %d" % i)
 g.options.sound = false; g.options.light = true
 g.start_level(); g.stop_audio()
 g.hearts = 99; g.spawn_time = 9999
 g.lane = 0
 g.player.position.x = g.LANES[0]
 g.boss_clock = 0.06 # closed window 0, just before warn
 g._process(0.05) # warn fires at lane 0
 check("S8 warning state", g.guardian_aim_event == "warning" and g.guardian_aim.target_lane == 0)
 g.lane = 2 # player moves away after the lock
 g.player.position.x = g.LANES[2]
 for i in range(22): g._process(0.05) # 1.1s: launch at ~1.0s
 var bolt = null
 for item in g.entities:
  if item.get_meta("guardian_aim", false): bolt = item
 check("S8 bolt on locked lane", bolt != null and bolt.get_meta("lane") == 0)
 check("S8 bolt at locked lane x", bolt != null and absf(bolt.position.x - g.LANES[0]) < 0.01)
 print("DONE fails=", fails)
 quit(1 if fails > 0 else 0)
