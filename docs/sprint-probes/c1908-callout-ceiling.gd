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
 for i in range(16): await process_frame
 g.set_process(false)
 var prog = g.progress_label.get_global_rect()
 var ceil_y := 0.0
 if g.has_method("hud_text_ceiling"): ceil_y = g.hud_text_ceiling()
 print("ceiling=", snappedf(ceil_y,0.1), " prog_rect=", prog, " banner_bottom=", snappedf(g.message.position.y + g.banner_text_height(),0.1))
 g.score_pops.clear()
 for k in range(4):
  g.spawn_score_pop(g.player.position + Vector3(0, 1.8, 0), "P%d" % k, Color("ffffff"))
 print("count=", g.score_pops.size())
 var worst := 9999.0
 for p in g.score_pops:
  var y: float = g.camera.unproject_position(p.node.position).y
  worst = minf(worst, y)
  print("POP [", p.node.text, "] screen_y=", snappedf(y,0.1), " in_hud_band=", y < prog.end.y + 6.0)
 print("highest_callout_y=", snappedf(worst,0.1), " hud_band_top=", snappedf(prog.end.y + 6.0,0.1))
 for i in range(3): await process_frame
 print("save ", args[0], " -> ", g.get_viewport().get_texture().get_image().save_png(args[0]))
 quit()
