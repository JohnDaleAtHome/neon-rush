extends SceneTree
func _init(): call_deferred("run")
func run():
 var args = OS.get_cmdline_user_args()
 var old_mode = args.size() > 0 and args[0] == "old"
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
 if old_mode: g.spawn_score_pop(g.player.position + Vector3(0, 1.8, 0), "LIMBO!", Color("9fd8ff"))
 else: g.spawn_score_pop(g.player.position + Vector3(0, 1.8, 0), "LIMBO!", Color("9fd8ff"), true)
 g.spawn_score_pop(g.player.position + Vector3(0, 1.8, 0), "+20", Color("a8ffc9"))
 for k in range(3):
  g.spawn_score_pop(g.player.position + Vector3(0, 1.8, 0), "+20", Color("a8ffc9"))
  var names = []
  for p in g.score_pops: names.append(p.node.text)
  print("after short spawn ", k, " pops=", names)
 var kept := false
 for p in g.score_pops:
  if p.node.text == "LIMBO!": kept = true
 print("dodge_name_survives=", kept)
 quit()
