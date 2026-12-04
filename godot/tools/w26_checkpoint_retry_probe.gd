extends SceneTree
# Step 41 probe: story death -> RETRY CHECKPOINT restores level; NEW JOURNEY resets; L4 shadow-catch variant.
var g
func _init(): call_deferred("run")
func step(n):
 for i in range(n):
  g.spawn_time = 9999
  g._process(1.0/60.0)
func read_journey():
 var f = FileAccess.open("user://journey.json", FileAccess.READ)
 return f.get_as_text() if f else "NO FILE"
func run():
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode="story"; g.level=2; g.pieces=["Moon Dew Vial","Silver Lantern"]; g.options.sound=false
 g.start_level(); g.stop_audio(); g.rng.seed=223
 g.spawn_time=9999
 g.hearts = 1
 g.guard = 0
 g.hurt()
 print("DEATH: running=",g.running," bell=",g.message.text.find("silver bell")>=0," action=[",g.action.text,"] level=",g.level," pieces=",g.pieces.size())
 g.on_action()
 print("RETRY: running=",g.running," level=",g.level," pieces=",g.pieces," hearts=",g.hearts," journey=",read_journey())
 # die again, then NEW JOURNEY resets
 g.hearts = 1
 g.guard = 0
 g.hurt()
 g.on_fresh_pressed()
 print("NEWJOURNEY: running=",g.running," level=",g.level," pieces=",g.pieces," journey=",read_journey())
 # L4 shadow catch -> bell variant + retry restores L4
 g.level=4; g.pieces=g.PIECES.slice(0,4)
 g.start_level(); g.stop_audio()
 g.spawn_time=9999
 g.shadow_gap = 2.6
 step(30)
 print("SHADOW: running=",g.running," bell=",g.message.text.find("shadow caught up")>=0," action=[",g.action.text,"] level=",g.level)
 g.on_action()
 print("SHADOW RETRY: running=",g.running," level=",g.level," pieces=",g.pieces.size()," gap=",g.shadow_gap)
 quit(0)
