extends SceneTree
func _init(): call_deferred("run")
func run():
 var args = OS.get_cmdline_user_args()
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(4): await process_frame
 g.options.sound=false; g.options.motion=false; g.options.light=false
 root.size = Vector2i(1082,500)
 for i in range(4): await process_frame
 g.stats["mission"]={"best":900,"distance":0,"treats":0,"seconds":0,"runs":3,"completions":0}
 g.mode = "mission"; g.start_level()
 for i in range(14): await process_frame
 g.score_pops.clear()
 g.spawn_score_pop(g.player.position + Vector3(0, 1.8, 0), "SO CLOSE!", Color("d8ccff"))
 var pop = g.score_pops[0]
 var shots := 0
 while is_instance_valid(pop.node) and pop.age < pop.life:
  await process_frame
  if shots == 0 and pop.age >= 0.2:
   print("ALPHA at age=", snappedf(pop.age,0.02), " alpha=", snappedf(pop.node.modulate.a,0.2))
   print("save ", args[0], " -> ", g.get_viewport().get_texture().get_image().save_png(args[0]))
   shots = 1
 if shots == 0: print("ALPHA sample missed")
 quit()
