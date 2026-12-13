extends SceneTree
func _init(): call_deferred("run")
func shift(g, jumping: bool) -> Array:
 g.start_level()
 g.stop_audio()
 if jumping: g.input_action(0)
 g.input_action(-1)
 var notes: Array[String] = []
 for p in g.audio_players: notes.append(p.stream.resource_path.get_file())
 return [notes,g.lane,roundi(g.velocity)]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 g.options.sound = true
 var grounded := shift(g,false)
 var takeoff := shift(g,true)
 print("LANE SHIFT: ground=",grounded," takeoff=",takeoff)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if grounded == [["whoosh.wav"],0,0] and takeoff == [["jump.wav"],0,9] else 1)
