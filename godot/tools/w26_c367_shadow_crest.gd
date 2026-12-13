extends SceneTree
func _init(): call_deferred("run")
func crest(g, warn: bool) -> Array:
 g.start_level()
 g.spawn_time = 999
 g.input_action(0)
 for i in range(13): g._process(0.025)
 g.stop_audio()
 if warn: g.shadow_gap = 6.005
 g._process(0.025)
 var clips: Array = []
 for p in g.audio_players: clips.append(p.stream.resource_path.get_file())
 return [clips, g.shadow_warning_active, roundi(g.height*100)]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "chase"
 g.options.sound = true
 var solo := crest(g,false)
 var shared := crest(g,true)
 print("CREST SHADOW: solo=",solo," with warning=",shared)
 var ok: bool = solo[0] == ["star.wav"] and shared[0] == ["powerdown.wav"] and not solo[1] and shared[1] and solo[2] == shared[2]
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
