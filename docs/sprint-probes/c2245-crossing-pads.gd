extends SceneTree
# C2245 probe: which touch pads are on screen during a scripted crossing, where
# the game needs no input at all.
func _init(): call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.options.sound=false
 g.options.buttons=true
 g.mode="story"; g.level=0; g.pieces=[]
 g.start_level(); g.stop_audio(); g.spawn_time=9999.0
 g.dew=6
 for i in range(30): g._process(1.0/60.0)
 await process_frame
 print("pending=%s" % str(g.pending_advance))
 g.on_action()
 for i in range(20): g._process(1.0/60.0)
 await process_frame
 print("unlock=%s running=%s" % [str(g.unlock), str(g.running)])
 var stack: Array = [g]
 while not stack.is_empty():
  var n = stack.pop_back()
  for c in n.get_children(): stack.append(c)
  if n is Button and n.is_visible_in_tree():
   print("PAD %s" % n.text.replace("\n"," "))
 print("PROGRESS %s" % g.progress_label.text)
 quit(0)
