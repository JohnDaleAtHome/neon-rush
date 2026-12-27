extends SceneTree
# C2295 probe: how the Shadow's catch reads on each mode. Walks a real Shadow
# Comet run at full hearts until the Shadow reaches the player and prints the
# checkpoint card, then does the same with one heart gone.
func _init(): call_deferred("run")
func run():
 for hearts in [3, 1]:
  var g=load("res://scenes/main.tscn").instantiate()
  root.add_child(g)
  for i in range(10): await process_frame
  g.options.sound=false; g.options.motion=false
  g.mode="story"; g.level=4; g.start_level()
  g.hearts = hearts
  g.shadow_gap = 2.4
  for i in range(60*3):
   g._process(1.0/60.0)
   if not g.running: break
   g.shadow_gap = 2.4
   g.hearts = hearts
  print("CATCH hearts=%d running=%s card=%s" % [hearts, str(g.running), str(g.message.text).replace("\n", " | ")])
  g.queue_free()
  for i in range(4): await process_frame
 quit(0)
