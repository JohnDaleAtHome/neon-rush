extends SceneTree
func _init(): call_deferred("run")
func reunion(g, audible: bool) -> Array:
 g.options.sound = audible
 g.level = 5
 g.pieces = g.PIECES.duplicate()
 g.start_level()
 g.finish_story()
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(), roundi(p.pitch_scale * 100), roundi(p.volume_db)])
 return [clips, g.reunion_card.visible, g.running, g.level]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "story"
 var audible := reunion(g,true)
 var muted := reunion(g,false)
 print("REUNION: sound on=", audible, " muted=", muted)
 var ok: bool = audible == [[["bell.wav",133,-16]],true,false,0] and muted == [[],true,false,0]
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
