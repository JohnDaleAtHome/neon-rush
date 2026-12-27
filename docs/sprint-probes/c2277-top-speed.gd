extends SceneTree
# C2277 probe: the run tracks the fastest speed it reached, and the results card
# names it only when the run actually ramped.
func _init(): call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.options.sound=false; g.options.motion=false
 g.mode="normal"; g.start_level()
 for i in range(60*8): g._process(1.0/60.0)
 print("TRACK start=%.1f now=%.1f top=%.1f" % [g.run_base_speed, g.speed, g.top_speed_reached])
 g.score=200; g.distance=150.0
 g.top_speed_reached = 22.0
 g.finish_run("test")
 print("FAST card=[%s]" % g.message.text.replace("\n"," | "))
 for i in range(4): await process_frame
 root.get_viewport().get_texture().get_image().save_png("/tmp/look/c2277-fast.png")
 g.mode="normal"; g.start_level()
 for i in range(60): g._process(1.0/60.0)
 g.score=60; g.distance=40.0
 g.finish_run("test")
 print("SLOW card=[%s]" % g.message.text.replace("\n"," | "))
 quit(0)
