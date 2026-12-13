extends SceneTree
func _init(): call_deferred("run")
func save(g, hearts: int) -> Array:
 g.start_level()
 g.stop_audio()
 g.hearts = hearts
 g.shield = true
 g.hurt()
 var notes: Array = []
 for p in g.audio_players: notes.append([p.stream.resource_path.get_file(), roundi(p.pitch_scale * 100)])
 return [notes, g.hearts, g.shield, g.running, g.pickup_feedback]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "chase"
 g.options.sound = true
 var normal := save(g,3)
 var clutch := save(g,1)
 print("SHIELD SAVE: normal=",normal," last heart=",clutch)
 var ok: bool = normal == [[["shield_absorb.wav",100]],3,false,true,"SHIELD SAVED YOU"] and clutch == [[["shield_absorb.wav",128]],1,false,true,"SHIELD SAVED YOU"]
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
