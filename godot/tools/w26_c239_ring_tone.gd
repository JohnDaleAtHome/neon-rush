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
 g.boss_clock = 9.62
 g.last_open = false
 g.update_eclipse_rings(0.0)
 var warning: String = g.audio_players.back().stream.resource_path.get_file()
 g.update_eclipse_rings(1.2)
 var launch = g.audio_players.back()
 var launch_clip: String = launch.stream.resource_path.get_file()
 var ring_pitch: float = launch.pitch_scale
 var rings: int = g.entities.filter(func(n): return n.get_meta("kind", "") == "ring").size()
 g.sound("whoosh")
 var ordinary_pitch: float = g.audio_players.back().pitch_scale
 print("RING: warning=", warning, " release=", launch_clip, " pitch=", ring_pitch, " default=", ordinary_pitch, " rings=", rings)
 var ok: bool = warning == "ring_telegraph.wav" and launch_clip == "whoosh.wav" and is_equal_approx(ring_pitch, 0.78) and ordinary_pitch == 1.0 and rings == 1
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
