extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 g.options.sound = true
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 var block = g.box(Vector3.ONE, Vector3(0, 0.3, 1.2), Color.WHITE)
 block.set_meta("kind", "low")
 block.set_meta("jump_clear", true)
 g.entities.append(block)
 g.height = 1.0
 g._process(0.01)
 g._process(0.01)
 var cue_count: int = g.audio_players.size()
 var pitch: int = roundi(g.audio_players.back().pitch_scale * 100) if cue_count > 0 else 0
 print("JUMP CLEAR pitch=%d cues=%d bonus=%d text=%s" % [pitch, cue_count, g.jump_bonus, g.pickup_feedback])
 var ok: bool = pitch == 124 and cue_count == 1 and g.jump_bonus == 20 and g.pickup_feedback == "+20 JUMP CLEAR"
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
