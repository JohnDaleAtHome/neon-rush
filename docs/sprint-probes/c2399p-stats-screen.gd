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
 # realistic history: a few runs per mode
 g.stats["easy"]={"best":3120,"distance":684,"treats":41,"seconds":97,"runs":12,"golds":3,"near_best":4}
 g.stats["normal"]={"best":5410,"distance":902,"treats":63,"seconds":121,"runs":27,"golds":9,"near_best":6}
 g.stats["hard"]={"best":1870,"distance":402,"treats":22,"seconds":61,"runs":5,"golds":0,"near_best":2}
 g.stats["chase"]={"best":2210,"distance":530,"treats":30,"seconds":78,"runs":8,"golds":1,"near_best":5}
 g.stats["daily"]={"best":430,"distance":300,"treats":12,"seconds":48,"runs":4}
 g.stats["daily_streak"]=3
 g.history=[]
 for i in range(6):
  g.history.append({"mode":"normal","score":4200+i*90,"distance":812+i*11,"treats":50,"seconds":110,"date":"2026-12-2%d" % (2+i),"outcome":"Out of hearts."})
 g.open_stats()
 for i in range(20): await process_frame
 await shot(args[0]+"/stats.png")
 print("stats visible=%s" % g.stats_popup.visible if g.stats_popup else "no popup")
 quit(0)
