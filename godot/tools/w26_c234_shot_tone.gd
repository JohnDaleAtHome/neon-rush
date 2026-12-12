extends SceneTree
func _init(): call_deferred("run")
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
 g.input_action(3)
 var shot_pitch: float = g.audio_players.back().pitch_scale
 var shot_count: int = g.entities.filter(func(n): return n.get_meta("kind", "") == "shot").size()
 g.sound("whoosh")
 var default_pitch: float = g.audio_players.back().pitch_scale
 print("SHOT TONE: player=", shot_pitch, " standard=", default_pitch, " projectiles=", shot_count, " cooldown=", g.fire_time)
 var ok: bool = shot_pitch > default_pitch and default_pitch == 1.0 and shot_count == 1 and g.fire_time == 0.3
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
