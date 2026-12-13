extends SceneTree
func _init(): call_deferred("run")
func arc(g, audible: bool) -> Array:
 g.options.sound = audible
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999
 g.input_action(0)
 for i in range(16): g._process(0.025)
 var cues: Array = []
 for p in g.audio_players: cues.append(p.stream.resource_path.get_file())
 return [cues,roundi(g.height*100),roundi(g.velocity*100)]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 var audible := arc(g,true)
 var muted := arc(g,false)
 print("JUMP APEX: audible=",audible," muted=",muted)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if audible[0] == ["jump.wav","star.wav"] and muted[0] == [] and audible.slice(1) == muted.slice(1) else 1)
