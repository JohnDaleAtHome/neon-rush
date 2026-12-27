extends SceneTree
func _init(): call_deferred("run")
func run():
 var args=OS.get_cmdline_user_args()
 var lvl:int=int(args[0]); var out:String=args[1]
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.options.sound=false; g.options.motion=false
 g.mode="story"; g.level=lvl; g.pieces=g.PIECES.slice(0,lvl+1)
 g.start_level(); g.stop_audio()
 var f:=0
 while g.running and f<60*90:
  g.hearts=9; g.shadow_gap=30.0
  g._process(1.0/60.0); f+=1
  if f%10==0: await process_frame
 print("POPS-AT-CLEAR n=%d" % g.score_pops.size())
 for k in range(3): await process_frame
 root.get_viewport().get_texture().get_image().save_png(out)
 print("CLEARED lvl=%d frame=%d running=%s" % [lvl,f,str(g.running)])
 quit(0)
