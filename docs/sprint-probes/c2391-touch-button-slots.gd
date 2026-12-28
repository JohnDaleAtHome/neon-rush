extends SceneTree
func _init(): call_deferred("run")
func dump(g, tag:String):
 var btns := []
 var stack := [g]
 while stack.size() > 0:
  var n = stack.pop_back()
  for c in n.get_children(): stack.append(c)
  if n is Button and n.is_visible_in_tree(): btns.append(n)
 for b in btns: print("%s %s x=%d..%d y=%d..%d" % [tag, b.text, int(b.global_position.x), int(b.global_position.x+b.size.x), int(b.global_position.y), int(b.global_position.y+b.size.y)])
func run():
 var g=load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(20): await process_frame
 g.options.sound=false; g.options.motion=false
 seed(4242); g.rng.seed = 4242
 g.mode="mission"; g.start_level(); g.stop_audio()
 for f in range(20): g._process(1.0/60.0)
 await process_frame
 await process_frame
 dump(g, "P0")
 g.mission_phase = 1; g.update_hud(); g.apply_options()
 for f in range(5): g._process(1.0/60.0)
 await process_frame
 dump(g, "P1")
 g.mission_phase = 2; g.update_hud(); g.apply_options()
 for f in range(5): g._process(1.0/60.0)
 await process_frame
 dump(g, "P2")
 # and story Palace for comparison
 quit(0)
