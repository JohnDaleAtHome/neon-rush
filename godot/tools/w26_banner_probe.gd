extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode="story";g.level=0;g.pieces=[];g.options.sound=false
 g.start_level();g.stop_audio();g.rng.seed=223
 for i in range(60*8): g._process(1.0/60.0)
 print("HINT@8s empty: ",g.message.text=="")
 # gold unlock on easy
 g.mode="easy";g.start_level();g.stop_audio()
 g.distance=249.0;g.collected=10
 var shown=false
 var shown_frames=0
 for i in range(60*6):
  g._process(1.0/60.0)
  if g.message.text.find("GOLD")>=0: shown=true; shown_frames+=1
 print("GOLD shown: ",shown," frames=",shown_frames," (~",shown_frames/60.0,"s) cleared_after=",g.message.text=="")
 quit(0)
