extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = true
 g.mode = "normal"
 g.start_level()
 g.stop_audio()
 for direction in [-1,1,1,-1]: g.input_action(direction)
 var together: int = g.audio_players.size()
 var lane: int = g.lane
 var length: float = g.audio_players[0].stream.get_length() / g.audio_players[0].pitch_scale
 await create_timer(length + 0.2).timeout
 var finished: bool = g.audio_players.is_empty()
 g.input_action(-1)
 var next: int = g.audio_players.size()
 print("SHUFFLE BURST: together=", together," lane=",lane," finished=",finished," next=",next)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if together == 1 and finished and next == 1 and lane == 1 else 1)
