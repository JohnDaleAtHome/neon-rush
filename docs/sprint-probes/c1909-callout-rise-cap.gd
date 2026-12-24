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
 for i in range(16): await process_frame
 var ceiling = g.hud_text_ceiling()
 print("ceiling=", snappedf(ceiling,0.1))
 g.score_pops.clear()
 g.spawn_score_pop(g.player.position + Vector3(0, 1.8, 0), "SLOT0", Color("ffffff"))
 g.spawn_score_pop(g.player.position + Vector3(0, 1.8, 0), "SLOT1", Color("ffffff"))
 var target = null
 for p in g.score_pops:
  if p.node.text == "SLOT1": target = p
 var top := 9999.0
 for k in range(30):
  await process_frame
  if target == null or not is_instance_valid(target.node): break
  var y: float = g.camera.unproject_position(target.node.position).y
  top = minf(top, y)
  if k % 4 == 0: print("  age=", snappedf(target.age,0.01), " y=", snappedf(y,0.1), " alpha=", snappedf(target.node.modulate.a,0.2))
 print("highest_y_reached=", snappedf(top,0.1), " ceiling=", snappedf(ceiling,0.1), " intrudes=", top < ceiling)
 quit()
