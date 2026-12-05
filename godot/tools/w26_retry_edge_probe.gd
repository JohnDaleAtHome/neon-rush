extends SceneTree
# Step 55 probe: checkpoint retry hearts/starvation edges.
var g
func run():
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode="story"; g.level=2; g.pieces=["Moon Dew Vial","Silver Lantern"]; g.options.sound=false
 g.start_level(); g.stop_audio(); g.rng.seed=223
 g.spawn_time=9999
 for round in range(2):
  for hit in range(3):
   g.guard = 0.0
   g.hurt()
  print("DRAIN_R",round,": hearts=",g.hearts," running=",g.running," action='",g.action.text,"' level=",g.level," pieces=",g.pieces.size())
  # hurt while beat is up must be ignored
  var lvl0 = g.level
  g.hurt()
  print("BEAT_HURT_IGNORED: level_same=",g.level == lvl0," running=",g.running)
  g.on_action()
  g.stop_audio()
  print("RETRY_R",round,": hearts=",g.hearts," (3) level=",g.level," pieces=",g.pieces.size()," running=",g.running)
  g.spawn_time=9999
 # unlock flag reset on the retry beat
 g.begin_unlock(); g.stop_audio()
 print("UNLOCK_SET: unlock=",g.unlock)
 for hit in range(3):
  g.guard = 0.0
  g.hurt()
 print("UNLOCK_RESET: unlock=",g.unlock," (false) action='",g.action.text,"'")
 quit(0)
func _init(): call_deferred("run")
