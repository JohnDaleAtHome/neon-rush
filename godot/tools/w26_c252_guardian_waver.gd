extends SceneTree
func _init(): call_deferred("run")
func hit(g) -> Array:
 g.stop_audio()
 var shot = g.box(Vector3(0.1, 0.1, 0.9), Vector3(g.boss.position.x, 1.4, -18.0), Color.WHITE)
 shot.set_meta("kind", "shot")
 g.entities.append(shot)
 g._process(0.01)
 var pitch: int = roundi(g.audio_players.back().pitch_scale * 100) if not g.audio_players.is_empty() else 0
 var result := [pitch, int(g.boss_hp), g.guardian_feedback]
 g.hit_stop_active = false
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
 g.spawn_time = 999
 g.boss_clock = 2.5
 g._process(0.01)
 var first = hit(g)
 var waver = hit(g)
 print("GUARDIAN WAVER: first=", first, " waver=", waver)
 var ok: bool = first == [100, 2, "HIT! Guardian 2 / 3"] and waver == [74, 1, "HIT! Guardian 1 / 3 - WAVERING!"]
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
