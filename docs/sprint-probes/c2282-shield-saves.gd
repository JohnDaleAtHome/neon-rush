extends SceneTree
func _init(): call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.options.sound=false; g.options.motion=false
 g.mode="normal"; g.start_level()
 for i in range(60): g._process(1.0/60.0)
 g.shield_saves = 2; g.magnets_taken = 1
 g.score=210; g.distance=160.0
 g.finish_run("test")
 print("SAVES card=[%s]" % g.message.text.replace("\n"," | "))
 for i in range(4): await process_frame
 root.get_viewport().get_texture().get_image().save_png("/tmp/look/c2282-saves.png")
 g.mode="normal"; g.start_level()
 for i in range(60): g._process(1.0/60.0)
 g.score=50; g.distance=40.0
 g.finish_run("test")
 print("NOSAVE card=[%s]" % g.message.text.replace("\n"," | "))
 quit(0)
