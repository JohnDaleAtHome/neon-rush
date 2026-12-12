extends SceneTree
func _init(): call_deferred("run")
func spawn(g, held: bool, audible: bool) -> Array:
 g.options.sound = audible
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.shield_time = 0.01
 g.shield = held
 g._process(0.02)
 g._process(0.02)
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(), roundi(p.volume_db)])
 var shields := 0
 for item in g.entities:
  if item.get_meta("kind") == "shield": shields += 1
 return [clips, shields, g.shield]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 var unprotected := spawn(g,false,true)
 var held := spawn(g,true,true)
 var muted := spawn(g,false,false)
 print("SHIELD AHEAD: unprotected=",unprotected," held=",held," muted=",muted)
 var ok: bool = unprotected == [[["bell.wav",-26]],1,false] and held == [[],1,true] and muted == [[],1,false]
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
