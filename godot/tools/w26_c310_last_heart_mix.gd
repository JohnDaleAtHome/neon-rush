extends SceneTree
func _init(): call_deferred("run")
func hit(g, hearts_before: int, audible: bool) -> Array:
 g.options.sound = audible
 g.start_level()
 g.stop_audio()
 g.hearts = hearts_before
 g.hurt()
 var cues: Array[String] = []
 for p in g.audio_players: cues.append(p.stream.resource_path.get_file() + ":" + str(roundi(p.volume_db)))
 return [cues, g.hearts, g.running]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "chase"
 var safe = hit(g, 3, true)
 var last = hit(g, 2, true)
 var defeat = hit(g, 1, true)
 var muted = hit(g, 2, false)
 print("HEART WARNING: safe=", safe, " last=", last, " defeat=", defeat, " muted=", muted)
 var ok: bool = safe == [["hurt.wav:-8"],2,true] and last == [["hurt.wav:-8","powerdown.wav:-17"],1,true]
 ok = ok and defeat == [["hurt.wav:-8"],0,false] and muted == [[],1,true]
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
