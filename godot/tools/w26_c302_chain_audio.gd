extends SceneTree
func _init(): call_deferred("run")
func expire(g, chain: int) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999
 g.chain = chain
 g.chain_time = 0.01
 g._process(0.02)
 g._process(0.02)
 var notes: Array = []
 for p in g.audio_players: notes.append([p.stream.resource_path.get_file(), roundi(p.volume_db)])
 return [notes,g.chain,g.pickup_feedback]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = true
 g.mode = "normal"
 var small := expire(g,1)
 var near := expire(g,2)
 print("CHAIN EXPIRY: single=",small," near=",near)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if small == [[],0,""] and near == [[["powerdown.wav",-18]],0,"SO CLOSE! CHAIN LOST"] else 1)
