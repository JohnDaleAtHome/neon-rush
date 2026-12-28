extends SceneTree
func _init(): call_deferred("run")
func shot(p:String):
 for k in range(14): await process_frame
 root.get_viewport().get_texture().get_image().save_png(p)
func run():
 var args=OS.get_cmdline_user_args()
 var outdir:String=args[0]
 var g=load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(20): await process_frame
 g.options.sound=false; g.options.motion=false
 await shot(outdir+"/boot.png")
 seed(4242); g.rng.seed = 4242
 g.mode="story"; g.level=3; g.pieces=g.PIECES.slice(0,3)
 g.start_level(); g.stop_audio()
 for f in range(200):
  if g.hearts <= 1: g.hearts = 9
  if g.shadow_gap<12.0: g.shadow_gap=40.0
  g._process(1.0/60.0)
 await shot(outdir+"/run.png")
 var sea := "Level 4 of 6: Storm Sea.\n2s short of clearing Storm Sea.\n3 of 5 bridge pieces safe.\nTide Pearl not saved.\nTake center to the far end.\nRight arch: SLIDE or Down."
 g.show_beat("The silver bell rings", sea, "RETRY CHECKPOINT")
 await shot(outdir+"/retry.png")
 var vp = root.get_viewport().get_visible_rect().size
 var last = g.panel.get_children().back()
 print("SMALL vp=%.0fx%.0f panel_top=%.0f panel_bottom=%.0f last_child_bottom=%.0f action_top=%.0f msg_top=%.0f" % [vp.x, vp.y, g.panel.global_position.y, g.panel.global_position.y+g.panel.size.y, last.global_position.y+last.size.y, g.action.global_position.y, g.message.global_position.y])
 quit(0)
