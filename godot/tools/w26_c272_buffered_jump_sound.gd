extends SceneTree
func _init(): call_deferred("run")
func land(g, buffered: bool) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999
 g.height = 0.02
 g.velocity = -2
 if buffered: g.input_action(0)
 g._process(0.02)
 var clips: Array[String] = []
 for p in g.audio_players: clips.append(p.stream.resource_path.get_file())
 return [clips, roundi(g.velocity), g.jump_buffer == 0.0]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 g.options.sound = true
 var bounce = land(g, true)
 var settle = land(g, false)
 print("BUFFERED LANDING: rebound=", bounce, " settle=", settle)
 var ok: bool = bounce == [["jump.wav"],9,true] and settle == [["shield_absorb.wav"],0,true]
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
