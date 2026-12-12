extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.light = true
 g.mode = "daily"
 g.stats["daily_last_date"] = g.daily_date()
 g.stats["daily"] = {"best": 100, "distance": 320, "treats": 5, "seconds": 60, "runs": 1}
 g.start_level()
 g.stop_audio()
 g.score = 250
 g.distance = 340
 g.finish_run("Jump low blocks.")
 await process_frame
 print("NEWBEST=", g.message.text.replace("\n", " | "))
 var g2 = load("res://scenes/main.tscn").instantiate()
 root.add_child(g2)
 for i in range(8): await process_frame
 g2.set_process(false)
 g2.options.sound = false
 g2.options.light = true
 g2.mode = "daily"
 g2.stats["daily_last_date"] = g2.daily_date()
 g2.stats["daily"] = {"best": 500, "distance": 320, "treats": 5, "seconds": 60, "runs": 1}
 g2.start_level()
 g2.stop_audio()
 g2.score = 250
 g2.distance = 340
 g2.finish_run("Jump low blocks.")
 await process_frame
 print("NOBEST=", g2.message.text.replace("\n", " | "))
 quit(0)
