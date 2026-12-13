extends SceneTree
func _init(): call_deferred("run")
func collect(g, before: int) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.dew = before
 var pickup = g.box(Vector3.ONE, Vector3(0, 0.8, -0.1), Color.WHITE)
 pickup.set_meta("kind", "orb")
 g.entities.append(pickup)
 g._process(0.01)
 var tones: Array = []
 for p in g.audio_players: tones.append([p.stream.resource_path.get_file(), roundi(p.pitch_scale * 100)])
 var cores: int = g.dew
 g.stop_audio()
 g._process(0.01)
 var next: Array = []
 for p in g.audio_players: next.append(p.stream.resource_path.get_file())
 return [tones, cores, g.pending_advance, next]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "story"
 g.options.sound = true
 var earlier := collect(g,4)
 var final_mochi := collect(g,5)
 print("MOON DEW: earlier=",earlier," sixth=",final_mochi)
 var ok: bool = earlier == [[["coin.wav",100]],5,false,[]] and final_mochi == [[["coin.wav",131]],6,true,["star.wav"]]
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
