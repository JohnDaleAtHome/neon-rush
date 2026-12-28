extends SceneTree
func _init(): call_deferred("run")
func shot(p:String):
 for k in range(4): await process_frame
 root.get_viewport().get_texture().get_image().save_png(p)
func run():
 var args=OS.get_cmdline_user_args()
 var outdir:String=args[0]
 var g=load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(20): await process_frame
 g.options.sound=false; g.options.motion=false
 seed(4242); g.rng.seed = 4242
 g.mode="story"; g.level=5; g.pieces=["Moon Dew Vial","Silver Lantern","Cinnamon Blossom","Tide Pearl","Eclipse Key"]; g.start_level(); g.stop_audio()
 for f in range(60): g._process(1.0/60.0)
 g.finale_stars = 12
 g.finish_story()
 for f in range(60): g._process(1.0/60.0)
 await shot(outdir+"/reunion.png")
 var view = root.get_viewport().get_visible_rect().size
 print("REUNION view=%s" % str(view))
 var stack=[g]; var out=[]
 while stack.size()>0:
  var n=stack.pop_back()
  for c in n.get_children(): stack.append(c)
  if n is Control and n.is_visible_in_tree():
   var t = ""
   if n is Label or n is Button: t = n.text.substr(0,60).replace("\n"," | ")
   if t != "" or n is Panel or n is PanelContainer:
    out.append("%s [%s] pos=(%d,%d) size=(%d,%d) %s" % [n.name, n.get_class(), int(n.global_position.x), int(n.global_position.y), int(n.size.x), int(n.size.y), t])
 for line in out: print("R "+line)
 quit(0)
