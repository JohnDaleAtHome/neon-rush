extends SceneTree
func _init(): call_deferred("run")
func complete(g, audible: bool) -> Array:
 g.options.sound = audible
 g.start_level()
 g.stop_audio()
 g.finale = true
 g.boss_hp = 0
 g.end_finale()
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(), roundi(p.pitch_scale * 100)])
 return [clips, g.message.text.contains("Mission complete!"), g.running, g.finale]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "mission"
 var audible := complete(g, true)
 var muted := complete(g, false)
 print("MISSION RESOLVE: audible=", audible, " muted=", muted)
 var ok: bool = audible == [[["piece.wav",89]],true,false,false] and muted == [[],true,false,false]
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
