extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.mode = "mission"
 g.start_level()
 g.stop_audio()
 g.mission_cores = 3
 g.score = 800
 g.update_hud()
 await process_frame
 print("P0=", g.hud.text.replace("\n", " | "))
 g.mission_phase = 1
 g.mission_cores = 6
 g.update_hud()
 await process_frame
 print("P1=", g.hud.text.replace("\n", " | "))
 g.mission_phase = 2
 g.update_hud()
 await process_frame
 print("P2=", g.hud.text.replace("\n", " | "))
 quit(0)
