extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 g.options.sound = true
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999
 for i in range(3): g.input_action(0)
 var first: int = g.audio_players.size()
 var unchanged: bool = g.velocity == 9.0 and g.jump_buffer == 0.0
 g.stop_audio()
 # An ordinary next jump must still chime after landing.
 for i in range(60): g._process(1.0 / 60.0)
 g.stop_audio()
 g.input_action(0)
 var next: int = g.audio_players.size()
 print("JUMP CUES: takeoff=", first, " next=", next, " takeoff unchanged=", unchanged)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if first == 1 and next == 1 and unchanged else 1)
