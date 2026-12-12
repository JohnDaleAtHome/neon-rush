extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = true
 g.mode = "daily"
 g.start_level()
 g.stop_audio()
 g.audio_players.clear()
 g.distance = 299.9
 g.speed = 14.0
 g.set_process(true)
 await process_frame
 await process_frame
 g.set_process(false)
 var kinds = []
 for p in g.audio_players: kinds.append(p.stream.resource_path if p.stream else "none")
 print("AUDIO=", kinds, " BEAT=", g.message.text.split("\n")[0])
 quit(0)
