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
 g.stats["easy"]={"best":3120,"distance":684,"treats":41,"seconds":97,"runs":12,"golds":3}
 g.stats["normal"]={"best":5410,"distance":902,"treats":63,"seconds":121,"runs":27,"golds":9}
 g.refresh_mode_bests()
 for i in range(6): await process_frame
 g.mode_select.show_popup()
 for i in range(10): await process_frame
 var pop = g.mode_select.get_popup()
 print("popup size=%s pos=%s screen=%s items=%d" % [pop.size, pop.position, root.get_visible_rect().size, pop.item_count])
 for i in range(pop.item_count):
  print("  item%d: %s" % [i, pop.get_item_text(i)])
 await shot(args[0]+"/picker.png")
 quit(0)
