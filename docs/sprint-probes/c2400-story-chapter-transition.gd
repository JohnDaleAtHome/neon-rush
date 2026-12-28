extends SceneTree
func _init(): call_deferred("run")
func state(g, tag:String):
 print("%s level=%d unlock=%s running=%s hearts=%d shield=%s magnet=%.1f score=%d hud=[%s]" % [tag, g.level, str(g.unlock), str(g.running), g.hearts, str(g.shield), g.magnet_time, int(g.score), g.hud.text.replace("\n"," / ")])
func run():
 var g=load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(20): await process_frame
 g.options.sound=false; g.options.motion=false
 seed(4242); g.rng.seed=4242
 g.mode="story"; g.level=1; g.pieces=["Moon Dew Vial"]; g.start_level(); g.stop_audio()
 for f in range(60): g._process(1.0/60.0)
 g.hearts = 2
 for f in range(1600):
  if g.hearts <= 0: g.hearts = 1
  g._process(1.0/60.0)
  if not g.running: break
 state(g, "A-cleared")
 g.action.emit_signal("pressed")
 for f in range(400):
  g._process(1.0/60.0)
  if g.level == 2: break
 state(g, "B-after-unlock")
 for f in range(60): g._process(1.0/60.0)
 state(g, "C-next-running")
 quit(0)
