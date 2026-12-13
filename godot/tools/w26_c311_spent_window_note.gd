extends SceneTree
func _init(): call_deferred("run")
func check_hit(g, clock: float, hit_lane: bool, audible: bool, prior_hits: int = 0) -> Array:
 g.options.sound = audible
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999
 g.boss_clock = clock
 g._process(0.01)
 g.stop_audio()
 g.boss_hits = prior_hits
 var hp: int = g.boss_hp
 var x: float = g.boss.position.x if hit_lane else g.boss.position.x + 4.0
 var shot = g.box(Vector3(0.1, 0.1, 0.9), Vector3(x, 1.4, -18.0), Color.WHITE)
 shot.set_meta("kind", "shot")
 g.entities.append(shot)
 g._process(0.01)
 var cues: Array[String] = []
 for p in g.audio_players: cues.append(p.stream.resource_path.get_file() + ":" + str(roundi(p.pitch_scale * 100)))
 return [cues, hp - g.boss_hp, g.guardian_feedback]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "story"
 g.level = 5
 g.pieces = g.PIECES.duplicate()
 var blocked = check_hit(g, 0.0, true, true)
 var open_miss = check_hit(g, 2.5, false, true)
 var open_hit = check_hit(g, 2.5, true, true)
 var spent_window = check_hit(g, 2.5, true, true, 2)
 var muted = check_hit(g, 2.5, true, false, 2)
 print("GUARDIAN IMPACT: blocked=", blocked, " open miss=", open_miss, " hit=", open_hit, " spent=", spent_window, " mute=", muted)
 var ok: bool = blocked == [["shield_absorb.wav:165"], 0, "Shield closed - wait for green"]
 ok = ok and open_miss == [["whoosh.wav:58"], 0, "Missed - align with guardian"] and open_hit[0] == ["guardian_hit.wav:100"] and open_hit[1] == 1
 ok = ok and spent_window == [["shield_absorb.wav:141"], 0, "Two hits landed - wait for green"]
 ok = ok and muted == [[], 0, "Two hits landed - wait for green"]
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
