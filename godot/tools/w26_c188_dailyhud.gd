extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.mode = "daily"
 g.stats["daily_last_date"] = g.daily_date()
 g.stats["daily"] = {"best": 900, "distance": 300, "treats": 8, "seconds": 60, "runs": 1}
 g.start_level()
 g.stop_audio()
 g.update_hud()
 await process_frame
 print("REPLAY_HUD=", g.hud.text.replace("\n", " | "))
 quit(0)
