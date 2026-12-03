extends SceneTree
# Step 30 probe: story L5 guardian fight flow - shield windows, hit cap, miss, kill -> finale, retry reset.
var g
func _init(): call_deferred("run")
func step(n):
 for i in range(n):
  g.spawn_time = 9999  # keep the arena clean: no wave spawns during the fight probe
  g._process(1.0/60.0)
func fire_at_boss():
 g.player.position.x = g.boss.position.x
 g.fire_time = 0.0
 g.guardian_feedback = ""
 g.input_action(3)
func fire_misaligned():
 g.player.position.x = g.boss.position.x + 2.5
 g.fire_time = 0.0
 g.guardian_feedback = ""
 g.input_action(3)
func wait_feedback():
 for i in range(90):
  step(1)
  if g.guardian_feedback != "": return g.guardian_feedback
 return "NO-FEEDBACK"
func run():
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode="story"; g.level=5; g.pieces=g.PIECES.duplicate(); g.options.sound=false
 g.start_level(); g.stop_audio(); g.rng.seed=223
 g.hearts=99; g.spawn_time=9999
 # A: shot during closed window
 g.boss_clock=0.2; step(1)
 fire_at_boss()
 var fa = wait_feedback()
 print("A closed: fb=[",fa,"] hp=",g.boss_hp," hits=",g.boss_hits," open=",g.last_open)
 # B: two aligned hits in one open window, third capped
 g.boss_clock=2.42; step(2)
 fire_at_boss()
 var fb1 = wait_feedback()
 print("B1 open hit: fb=[",fb1,"] hp=",g.boss_hp," hits=",g.boss_hits)
 fire_at_boss()
 var fb2 = wait_feedback()
 print("B2 open hit: fb=[",fb2,"] hp=",g.boss_hp," hits=",g.boss_hits)
 fire_at_boss()
 var fb3 = wait_feedback()
 print("B3 capped: fb=[",fb3,"] hp=",g.boss_hp," hits=",g.boss_hits," still_open=",g.last_open)
 # wait for the current window to close, then the next to open (resets boss_hits)
 for i in range(400):
  step(1)
  if not g.last_open: break
 for i in range(400):
  step(1)
  if g.last_open: break
 print("C window: clock=",g.boss_clock," open=",g.last_open," hits_reset=",g.boss_hits==0)
 # C: misaligned shot in a fresh open window
 fire_misaligned()
 var fc = wait_feedback()
 print("C miss: fb=[",fc,"] hp=",g.boss_hp," hits=",g.boss_hits)
 # D: aligned kill shot in the same window -> finale
 fire_at_boss()
 var fd = wait_feedback()
 step(5)
 print("D kill: fb=[",fd,"] hp=",g.boss_hp," finale=",g.finale)
 # E: retry resets boss state
 g.start_level(); g.stop_audio()
 print("E retry: hp=",g.boss_hp," hits=",g.boss_hits," clock=",g.boss_clock," open=",g.last_open," finale=",g.finale," running=",g.running)
 quit(0)
