extends SceneTree
# C2278 probe: the endless results card summarises the power-ups the run took,
# and stays silent when it took none.
func _init(): call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.options.sound=false; g.options.motion=false
 g.mode="normal"; g.start_level()
 for i in range(60): g._process(1.0/60.0)
 g.magnets_taken = 3; g.shields_taken = 2
 g.score=220; g.distance=180.0
 g.finish_run("test")
 print("POWER card=[%s]" % g.message.text.replace("\n"," | "))
 for i in range(4): await process_frame
 root.get_viewport().get_texture().get_image().save_png("/tmp/look/c2278-power.png")
 g.mode="normal"; g.start_level()
 for i in range(60): g._process(1.0/60.0)
 g.score=40; g.distance=30.0
 g.finish_run("test")
 print("PLAIN card=[%s]" % g.message.text.replace("\n"," | "))
 quit(0)
