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
 g.boss_clock = 0.1
 g.last_open = false
 g.lane = 0
 g.update_guardian_aim(0.0)
 g.lane = 2
 g.update_guardian_aim(1.0)
 g.update_guardian_aim(0.1)
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(), roundi(p.pitch_scale * 100)])
 var aimed_lanes: Array = []
 for entity in g.entities:
  if entity.get_meta("guardian_aim", false): aimed_lanes.append(entity.get_meta("lane"))
 print("BOLT RELEASE: clips=", clips, " lanes=", aimed_lanes)
 var ok: bool = clips == [["bolt_warning.wav",100],["whoosh.wav",125]] and aimed_lanes == [0]
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
