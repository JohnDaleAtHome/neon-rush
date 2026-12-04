extends SceneTree
# Step 37 probe: story L5 finale - real star catches, storm completion, reunion beat, NEW JOURNEY reset.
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
 g.mode="story"; g.level=5; g.pieces=g.PIECES.duplicate(); g.options.sound=false
 g.start_level(); g.stop_audio(); g.rng.seed=223
 g.hearts=99; g.spawn_time=9999
 g.boss_hp = 1
 # kill shot in the first open window
 var frames=0
 while not g.finale and frames < 1200:
  step(1); frames+=1
  if g.last_open and g.fire_time<=0 and g.boss:
   g.player.position.x = g.boss.position.x
   g.guardian_feedback=""
   g.input_action(3)
 print("FINALE begin: finale=",g.finale," progress=[",g.progress_label.text,"]")
 # catch real stars: steer player under the nearest falling star
 frames=0
 var catches0 = g.finale_stars
 while g.finale and frames < 900:
  step(1); frames+=1
  var best=null; var bz=-999.0
  for e in g.entities:
   if e.get_meta("kind")=="star" and e.position.z > bz and e.position.z < 2.0:
    bz=e.position.z; best=e
  if best: g.player.position.x = best.position.x
 print("FINALE storm: frames=",frames," stars_caught=",g.finale_stars-catches0," score=",int(g.score))
 print("REUNION: running=",g.running," level=",g.level," pieces=",g.pieces," beat_has_mooncake=",g.message.text.find("Mooncake")>=0," action=[",g.action.text,"]")
 var f = FileAccess.open("user://journey.json", FileAccess.READ)
 print("CHECKPOINT: ", f.get_as_text() if f else "NO FILE")
 g.on_action()
 print("NEWJOURNEY: running=",g.running," level=",g.level," mode=",g.mode," hearts=",g.hearts)
 quit(0)
