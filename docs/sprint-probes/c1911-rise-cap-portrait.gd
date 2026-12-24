extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(4): await process_frame
 g.options.sound=false; g.options.motion=false; g.options.light=false
 g.stats["mission"]={"best":900,"distance":0,"treats":0,"seconds":0,"runs":3,"completions":0}
 for dim in [Vector2i(390,844), Vector2i(1082,500)]:
  root.size = dim
  for i in range(6): await process_frame
  g.mode = "mission"; g.start_level()
  for i in range(14): await process_frame
  var ceiling: float = g.hud_text_ceiling()
  g.set_process(false)
  g.score_pops.clear()
  for k in range(3): g.spawn_score_pop(g.player.position + Vector3(0, 1.8, 0), "C%d" % k, Color("ffffff"))
  for pop in g.score_pops:
   var cap_y: float = float(pop.get("cap_y", 1.0e9))
   var sy: float = g.camera.unproject_position(Vector3(pop.node.position.x, cap_y, pop.node.position.z)).y
   print("DIM ", dim, " ceiling=", snappedf(ceiling,0.1), " pop_y=", snappedf(g.camera.unproject_position(pop.node.position).y,0.1), " cap_screen=", snappedf(sy,0.1), " overshoot=", snappedf(ceiling - sy,0.1))
  g.set_process(true)
  g.running = false
  for i in range(3): await process_frame
 quit()
