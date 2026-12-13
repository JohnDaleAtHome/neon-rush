extends SceneTree
func _init(): call_deferred("run")
func clips(g) -> Array[String]:
 var result: Array[String] = []
 for p in g.audio_players: result.append(p.stream.resource_path.get_file() + ":" + str(roundi(p.volume_db)))
 return result
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "story"
 g.level = 5
 g.pieces = g.PIECES.duplicate()
 g.options.sound = true
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999
 g.boss_clock = 2.39
 g._process(0.02)
 var opened = clips(g)
 g.stop_audio()
 g.boss_clock = 4.79
 g._process(0.02)
 g._process(0.02)
 var closed = clips(g)
 var ok: bool = opened == ["shield_open.wav:-8"] and closed == ["powerdown.wav:-19", "bolt_warning.wav:-8"] and not g.last_open
 print("SHIELD: opened=", opened, " closed over two frames=", closed)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
