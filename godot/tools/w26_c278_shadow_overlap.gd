extends SceneTree
func _init(): call_deferred("run")
func enter(g, pickup: bool) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.shadow_gap = 6.005
 if pickup:
  var treat = g.box(Vector3.ONE, Vector3(0, 0.8, -0.1), Color.WHITE)
  treat.set_meta("kind", "orb")
  g.entities.append(treat)
 g._process(0.02)
 var clips: Array[String] = []
 for p in g.audio_players: clips.append(p.stream.resource_path.get_file())
 return [clips, roundi(g.shadow_gap * 100), g.shadow_warning_active]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = true
 g.mode = "chase"
 var danger := enter(g, false)
 var relief := enter(g, true)
 print("SHADOW CUES: sustained danger=", danger, " immediate relief=", relief)
 var ok: bool = danger == [["powerdown.wav"],598,true] and relief == [["coin.wav","star.wav"],738,false]
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
