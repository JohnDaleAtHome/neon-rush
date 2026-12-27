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
 var frame:=0
 while g.running and frame<60*120:
  g.hearts=9; g.shadow_gap=30.0
  g._process(1.0/60.0); frame+=1
  if frame%10==0: await process_frame
 for i in range(10): g._process(1.0/60.0)
 for k in range(3): await process_frame
 root.get_viewport().get_texture().get_image().save_png(out)
 print("CLEAR lvl=%d frame=%d running=%s msg=%s" % [lvl,frame,str(g.running),g.message.text.replace("\n"," | ").substr(0,70)])
 quit(0)
