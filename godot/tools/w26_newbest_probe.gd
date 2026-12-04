extends SceneTree
# Step 42 probe: mid-run NEW BEST flash - one-flash rule, prior-best requirement, per-run rearm.
var g
func _init(): call_deferred("run")
func step(n):
 for i in range(n):
  g.spawn_time = 9999
  g._process(1.0/60.0)
func run():
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode="easy"; g.options.sound=false
 g.stats["easy"] = {"best":100,"distance":0,"treats":0,"seconds":0,"runs":1}
 g.start_level(); g.stop_audio(); g.rng.seed=223
 g.spawn_time=9999
 print("START: run_best_at_start=",g.run_best_at_start)
 g.score = 99
 step(2)
 print("BELOW: flashed=",g.new_best_announced," fb=[",g.pickup_feedback,"]")
 g.score = 101
 step(2)
 print("PASS: flashed=",g.new_best_announced," fb=[",g.pickup_feedback,"]")
 g.pickup_feedback = ""
 step(120)
 print("ONCE: still_flashed=",g.new_best_announced," no_repeat=",g.pickup_feedback!="NEW BEST!")
 # rearm on a new run
 g.start_level(); g.stop_audio()
 print("REARM: announced_reset=",g.new_best_announced==false," run_best=",g.run_best_at_start)
 # no prior best -> never flashes (finding E behavior)
 g.stats["easy"] = {"best":0,"distance":0,"treats":0,"seconds":0,"runs":0}
 g.start_level(); g.stop_audio()
 g.score = 500
 step(2)
 print("NOBEST: flashed=",g.new_best_announced," (expected false - first-run behavior is Dec 9 item 5)")
 quit(0)
