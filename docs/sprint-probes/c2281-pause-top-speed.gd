extends SceneTree
func _init(): call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.options.sound=false; g.options.motion=false
 g.mode="normal"; g.start_level()
 for i in range(60*4): g._process(1.0/60.0)
 g.top_speed_reached = 19.0
 g.toggle_pause()
 print("FAST pause=[%s]" % g.message.text.replace("\n"," | "))
 g.toggle_pause()
 g.mode="normal"; g.start_level()
 for i in range(60): g._process(1.0/60.0)
 g.toggle_pause()
 print("SLOW pause=[%s]" % g.message.text.replace("\n"," | "))
 quit(0)
