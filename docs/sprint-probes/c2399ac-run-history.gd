extends SceneTree
func _init(): call_deferred("run")
func shot(p:String):
 for k in range(4): await process_frame
 root.get_viewport().get_texture().get_image().save_png(p)
func run():
 var args=OS.get_cmdline_user_args()
 var g=load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(40): await process_frame
 g.options.sound=false
 g.stats["normal"]={"best":5410,"distance":902,"treats":63,"seconds":121,"runs":27,"golds":9}
 g.history=[]
 var modes=["normal","chase","daily","story","mission","hard"]
 for i in range(12):
  g.history.append({"mode":modes[i%6],"score":4200+i*137,"distance":812+i*23,"treats":40+i,"seconds":100+i*7,"completed_at":"2026-12-%02dT14:3%d:00" % [16+i%12, i%10],"outcome":"Out of hearts." if i%3 else "Reached the Guardian and fell."})
 g.open_stats()
 for i in range(20): await process_frame
 var target = null
 var stack = [g]
 while not stack.is_empty() and target == null:
  var n = stack.pop_back()
  for c in n.get_children():
   if c is Button and c.text == "VIEW FULL RUN HISTORY": target = c
   stack.append(c)
 print("found=%s" % (target != null))
 if target != null: target.pressed.emit()
 for i in range(20): await process_frame
 await shot(args[0]+"/history.png")
 print("history opened")
 quit(0)
