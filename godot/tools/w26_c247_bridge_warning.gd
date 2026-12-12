extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "chase"
 g.options.sound = true
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999
 var bridge = g.box(Vector3(4.0, 0.2, 2.0), Vector3(0, 0.1, -(1.1 + 1.1*g.speed)), Color.WHITE)
 bridge.set_meta("kind", "bridge")
 g.entities.append(bridge)
 g._process(0.01)
 g._process(0.01)
 var warned: bool = bridge.get_meta("warned", false) and not bridge.get_meta("collapsed", false)
 var before: Array[String] = []
 for p in g.audio_players: before.append(p.stream.resource_path.get_file())
 bridge.position.z = -(1.1 + 0.45*g.speed)
 g._process(0.01)
 var after: Array[String] = []
 for p in g.audio_players: after.append(p.stream.resource_path.get_file())
 var drop_pitch: int = roundi(g.audio_players.back().pitch_scale * 100) if not g.audio_players.is_empty() else 0
 var dropped: bool = bridge.get_meta("collapsed", false)
 print("BRIDGE WARN: warned=", warned, " cues=", before, " drop=", dropped, " cues=", after, " drop pitch %=", drop_pitch)
 var ok: bool = warned and dropped and before == ["shield_absorb.wav"] and after == ["shield_absorb.wav", "whoosh.wav"] and drop_pitch == 57
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
