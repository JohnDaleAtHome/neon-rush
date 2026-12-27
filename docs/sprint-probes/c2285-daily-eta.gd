extends SceneTree
# C2285 probe: the Daily card's "same route" line now carries the time left
# before the route changes, and the number matches the system clock.
func _init(): call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.options.sound=false; g.options.motion=false
 var now := Time.get_time_dict_from_system()
 print("CLOCK %02d:%02d eta=%s" % [int(now.hour), int(now.minute), g.daily_route_eta()])
 g.mode="daily"; g.start_level()
 for i in range(60): g._process(1.0/60.0)
 g.score = 320; g.distance = 120.0
 g.finish_run("test")
 for i in range(3): await process_frame
 print("CARD=[%s]" % g.message.text.replace("\n"," | "))
 for i in range(3): await process_frame
 root.get_viewport().get_texture().get_image().save_png("/tmp/look/c2285-daily.png")
 quit(0)
