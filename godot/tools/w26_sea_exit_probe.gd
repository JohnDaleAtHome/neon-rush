extends SceneTree
# Step 48 probe: story L3 playable sea exit - input stays live during the crossing, piece awarded at the end.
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
 g.mode="story"; g.level=3; g.pieces=g.PIECES.slice(0,3); g.options.sound=false
 g.start_level(); g.stop_audio(); g.rng.seed=223
 g.hearts=99; g.spawn_time=9999
 g.elapsed = 26.5
 step(60)
 print("TRIGGER: pending=",g.pending_advance," action=[",g.action.text,"]")
 g.on_action()
 print("UNLOCK: unlock=",g.unlock," sea_exit=",g.playable_sea_exit()," progress=[",g.progress_label.text,"]")
 # input stays live during the sea crossing
 g.lane = 1
 g.input_action(-1)
 var lane_ok = g.lane == 0
 g.input_action(0)
 print("INPUT: lane_moved=",lane_ok," jump_velocity=",g.velocity," (live during sea exit)")
 # non-sea unlock blocks input (L2 contrast)
 g.mode="story"; g.level=2; g.pieces=g.PIECES.slice(0,2)
 g.start_level(); g.stop_audio(); g.rng.seed=223
 g.hearts=99; g.spawn_time=9999
 g.elapsed = 25.5
 step(60)
 g.on_action()
 g.lane = 1
 g.input_action(-1)
 print("L2BLOCK: lane_after_input=",g.lane," (1 = input blocked on non-sea unlock)")
 # sea exit completes
 g.mode="story"; g.level=3; g.pieces=g.PIECES.slice(0,3)
 g.start_level(); g.stop_audio(); g.rng.seed=223
 g.hearts=99; g.spawn_time=9999
 g.elapsed = 26.5
 step(60)
 g.on_action()
 step(60*6)
 print("DONE: level=",g.level," pieces=",g.pieces," unlock=",g.unlock)
 quit(0)
