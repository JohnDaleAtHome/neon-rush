extends SceneTree
func _init(): call_deferred("run")
func land(g, down: float) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999
 g.height = 0.04
 g.velocity = down
 g._process(0.02)
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(), roundi(p.volume_db)])
 return [clips,roundi(g.height * 100),roundi(g.velocity * 100)]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 g.options.sound = true
 var soft := land(g,-3.0)
 var firm := land(g,-9.0)
 print("LANDING WEIGHT: soft=",soft," firm=",firm)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if soft == [[["shield_absorb.wav",-25]],0,0] and firm == [[["shield_absorb.wav",-21]],0,0] else 1)
