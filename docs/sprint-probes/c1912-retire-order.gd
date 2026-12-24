extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(4): await process_frame
 g.options.sound=false; g.options.motion=false; g.options.light=false
 root.size = Vector2i(1082,500)
 for i in range(4): await process_frame
 g.stats["mission"]={"best":900,"distance":0,"treats":0,"seconds":0,"runs":3,"completions":0}
 g.mode = "mission"; g.start_level()
 for i in range(14): await process_frame
 g.set_process(false)
 g.score_pops.clear()
 g.spawn_score_pop(g.player.position + Vector3(0, 1.8, 0), "THE GUARDIAN WAKES", Color("ffb27a"))
 for k in range(3):
  g.spawn_score_pop(g.player.position + Vector3(0, 1.8, 0), "+20", Color("a8ffc9"))
  var names = []
  for p in g.score_pops: names.append(p.node.text)
  print("after short spawn ", k, " pops=", names)
 var kept := false
 for p in g.score_pops:
  if p.node.text == "THE GUARDIAN WAKES": kept = true
 print("announcement_survives=", kept)
 quit()
