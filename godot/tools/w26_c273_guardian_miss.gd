extends SceneTree
func _init(): call_deferred("run")
func shoot(g, off_lane: bool, open: bool) -> Array:
 g.start_level()
 g.spawn_time = 999
 g.boss_clock = 2.5 if open else 0.1
 g._process(0.01)
 g.stop_audio()
 var x: float = g.boss.position.x + (2.0 if off_lane else 0.0)
 var shot = g.box(Vector3(0.1, 0.1, 0.9), Vector3(x, 1.4, -18.0), Color.WHITE)
 shot.set_meta("kind", "shot")
 g.entities.append(shot)
 g._process(0.01)
 var clips: Array = []
 for p in g.audio_players:
  clips.append([p.stream.resource_path.get_file(), roundi(p.pitch_scale * 100), roundi(p.volume_db)])
 return [clips, int(g.boss_hp), g.guardian_feedback]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "story"
 g.level = 5
 g.pieces = g.PIECES.duplicate()
 g.options.sound = true
 var miss = shoot(g, true, true)
 var blocked = shoot(g, false, false)
 var hit = shoot(g, false, true)
 print("GUARDIAN OUTCOME: miss=", miss, " blocked=", blocked, " hit=", hit)
 var ok: bool = miss == [[["whoosh.wav", 58, -23]], 3, "Missed - align with guardian"] and blocked == [[["shield_absorb.wav",165,-8]],3,"Shield closed - wait for green"] and hit == [[["guardian_hit.wav",100,-8]],2,"HIT! Guardian 2 / 3"]
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
