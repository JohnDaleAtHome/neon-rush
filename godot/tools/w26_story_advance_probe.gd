extends SceneTree
# Step 34 probe: story advance flow - L0 dew 6/6 -> encounter -> unlock -> piece+level+checkpoint; L1 timed advance.
var g
func _init(): call_deferred("run")
func step(n):
 for i in range(n):
  g.spawn_time = 9999
  g._process(1.0/60.0)
func spawn_orb():
 var orb = g.box(Vector3(0.3,0.3,0.3), Vector3(g.player.position.x, 0.9, 0.5), Color("9fd8ff"))
 orb.set_meta("kind","orb"); orb.set_meta("lane",1)
 g.entities.append(orb)
func run():
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode="story"; g.level=0; g.pieces=[]; g.options.sound=false
 g.start_level(); g.stop_audio(); g.rng.seed=223
 g.hearts=99; g.spawn_time=9999
 # L0: collect 6 dew
 for j in range(6):
  spawn_orb(); step(2)
 step(2)
 print("L0: dew=",g.dew," pending=",g.pending_advance," action=[",g.action.text,"] running=",g.running)
 g.on_action()
 print("L0 unlock: unlock=",g.unlock," running=",g.running," pending=",g.pending_advance)
 step(60*6)
 print("L0 done: level=",g.level," pieces=",g.pieces," dew=",g.dew," unlock=",g.unlock," running=",g.running)
 var f = FileAccess.open("user://journey.json", FileAccess.READ)
 print("L0 checkpoint: ", f.get_as_text() if f else "NO FILE")
 # L1: timed advance at 25s
 g.elapsed = 24.5
 step(60)
 print("L1: elapsed=",g.elapsed," pending=",g.pending_advance," action=[",g.action.text,"]")
 g.on_action()
 step(60*6)
 print("L1 done: level=",g.level," pieces=",g.pieces," running=",g.running)
 f = FileAccess.open("user://journey.json", FileAccess.READ)
 print("L1 checkpoint: ", f.get_as_text() if f else "NO FILE")
 quit(0)
