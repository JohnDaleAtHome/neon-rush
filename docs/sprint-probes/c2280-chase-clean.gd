extends SceneTree
func _init(): call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.options.sound=false; g.options.motion=false
 g.mode="chase"; g.start_level()
 for i in range(60): g._process(1.0/60.0)
 g.score=260; g.distance=90.0
 g.finish_run("CAUGHT")
 print("CLEAN chase=[%s]" % g.message.text.replace("\n"," | "))
 for i in range(4): await process_frame
 root.get_viewport().get_texture().get_image().save_png("/tmp/look/c2280-chase.png")
 g.mode="chase"; g.start_level()
 for i in range(60): g._process(1.0/60.0)
 g.score=260; g.distance=90.0; g.hurt()
 g.finish_run("CAUGHT")
 print("HIT chase=[%s]" % g.message.text.replace("\n"," | "))
 quit(0)
