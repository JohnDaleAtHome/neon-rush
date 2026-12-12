extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode = "normal"; g.options.sound = true
 g.start_level()
 var kinds = []
 for p in g.audio_players: kinds.append(p.stream.resource_path if p.stream else "none")
 print("GO=", kinds, " running=", g.running)
 quit(0)
