extends SceneTree
func _init(): call_deferred("run")
func caught(g, audible: bool) -> Array:
 g.options.sound = audible
 g.start_level()
 g.shadow_gap = 2.51
 g._process(0.02)
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(), roundi(p.pitch_scale * 100)])
 return [clips,g.running,g.message.text.contains("The shadow caught up.")]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "chase"
 var chase := caught(g,true)
 var muted := caught(g,false)
 g.mode = "story"
 g.level = 4
 g.pieces = g.PIECES.slice(0,4)
 var story := caught(g,true)
 print("SHADOW DEFEAT: chase=",chase," muted=",muted," story=",story)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if chase == [[["hurt.wav",65]],false,true] and muted == [[],false,true] and story == [[["bell.wav",100]],false,true] else 1)
