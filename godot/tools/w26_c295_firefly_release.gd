extends SceneTree
func _init(): call_deferred("run")
func cross(g, level: int) -> Array:
 g.level = level
 g.pieces = g.PIECES.slice(0,level)
 g.start_level()
 g.stop_audio()
 g.begin_unlock()
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(), roundi(p.pitch_scale * 100)])
 return [clips, g.unlock, g.music_player.playing]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "story"
 g.options.sound = true
 var lantern := cross(g,1)
 var firefly := cross(g,2)
 print("ACCEPT CROSSING: Lantern=",lantern," Firefly=",firefly)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if lantern == [[["star.wav",100]],true,true] and firefly == [[["star.wav",150]],true,true] else 1)
