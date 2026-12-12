extends SceneTree
func _init(): call_deferred("run")
func sample(g, audible: bool) -> Array:
 g.options.sound = audible
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999
 g.height = 0.04
 g.velocity = -3.0
 g._process(0.02)
 g._process(0.02)
 var clips: Array[String] = []
 for p in g.audio_players:
  clips.append(p.stream.resource_path.get_file() + ":" + str(roundi(p.volume_db)))
 return [clips, roundi(g.height * 100), roundi(g.velocity * 100)]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 var audible = sample(g, true)
 var muted = sample(g, false)
 print("LANDING: audible=", audible, " muted=", muted)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if audible == [["shield_absorb.wav:-25"],0,0] and muted == [[],0,0] else 1)
