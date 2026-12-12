extends SceneTree
func _init(): call_deferred("run")
func change(g, key: int) -> Array:
 g.stop_audio()
 g.input_action(key)
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(), roundi(p.pitch_scale * 100), roundi(p.volume_db)])
 return [g.lane, clips]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = true
 g.mode = "normal"
 g.start_level()
 var left := change(g,-1)
 var edge := change(g,-1)
 var right := change(g,1)
 g.height = 1.0
 var air := change(g,1)
 g.height = 0.0
 g.options.sound = false
 var muted := change(g,-1)
 print("LANE CUES: left=",left," edge=",edge," right=",right," air=",air," muted=",muted)
 var ok: bool = left == [0,[["whoosh.wav",115,-28]]] and edge == [0,[]] and right == [1,[["whoosh.wav",115,-28]]] and air == [2,[]] and muted == [1,[]]
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
