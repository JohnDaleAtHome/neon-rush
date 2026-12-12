extends SceneTree
func _init(): call_deferred("run")
func check(g, audible: bool) -> Array:
 g.options.sound = audible
 g.start_level()
 g.stop_audio()
 g.shield = true
 g.hurt()
 var cues: Array[String] = []
 for p in g.audio_players: cues.append(p.stream.resource_path.get_file())
 return [cues, g.shield, g.hearts, g.pickup_feedback]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "chase"
 var normal = check(g, true)
 var muted = check(g, false)
 print("SHIELD_SAVE audible=", normal, " muted=", muted)
 var ok: bool = normal == [["shield_absorb.wav"], false, 3, "SHIELD SAVED YOU"] and muted == [[], false, 3, "SHIELD SAVED YOU"]
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
