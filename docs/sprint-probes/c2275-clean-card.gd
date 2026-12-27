extends SceneTree
# C2275 probe: a chapter cleared without a hit says so; one with a hit does not.
func _init(): call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.options.sound=false; g.options.motion=false
 g.mode="story"; g.level=0; g.start_level()
 for i in range(60): g._process(1.0/60.0)
 g.score = 120; g.dew = 6
 for i in range(6): g._process(1.0/60.0)
 print("CLEAN card=[%s]" % g.message.text.replace("\n"," | "))
 for i in range(4): await process_frame
 root.get_viewport().get_texture().get_image().save_png("/tmp/look/c2275-clean.png")
 g.finish_run("test")
 for i in range(3): await process_frame
 g.mode="story"; g.level=0; g.start_level()
 for i in range(60): g._process(1.0/60.0)
 g.score = 120; g.hurt(); g.dew = 6
 for i in range(6): g._process(1.0/60.0)
 print("HIT card=[%s]" % g.message.text.replace("\n"," | "))
 quit(0)
