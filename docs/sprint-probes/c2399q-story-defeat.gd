extends SceneTree
func _init(): call_deferred("run")
func shot(p:String):
 for k in range(4): await process_frame
 root.get_viewport().get_texture().get_image().save_png(p)
func run():
 var args=OS.get_cmdline_user_args()
 var g=load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(30): await process_frame
 g.options.sound=false; g.options.motion=false
 seed(4242); g.rng.seed = 4242
 g.mode="story"; g.level=1; g.pieces=["amber"]; g.start_level(); g.stop_audio()
 for f in range(240): g._process(1.0/60.0)
 g.hearts = 1
 g.last_hit_kind = "tall"
 g.hurt()
 for f in range(160): g._process(1.0/60.0)
 print("ACTION: %s" % g.action.text)
 print("CARD: %s" % g.message.text.replace("\n"," / "))
 await shot(args[0]+"/retry.png")
 quit(0)
