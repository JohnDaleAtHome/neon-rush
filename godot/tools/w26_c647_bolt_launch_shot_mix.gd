extends SceneTree
func _init(): call_deferred("run")
func frame(g, fire: bool) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.boss_clock = 4.81
 g._process(0.025)
 g.input_action(1)
 var cues: Array = []
 for i in range(1,51):
  if i == 30 and fire: g.input_action(3)
  var before: Array = g.audio_players.duplicate()
  var was_incoming: bool = g.guardian_aim_event == "released"
  g._process(0.025)
  if not was_incoming and g.guardian_aim_event == "released":
   for p in g.audio_players:
    if not before.has(p): cues.append([p.stream.resource_path.get_file(),roundi(p.volume_db)])
   break
 return [cues,g.guardian_aim_event,g.boss_hp,g.hearts]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "story"
 g.level = 5
 g.pieces = g.PIECES.duplicate()
 g.options.sound = true
 g.options.reduced_motion = true
 var solo := frame(g,false)
 var both := frame(g,true)
 print("BOLT LAUNCH AND SHOT MIX: solo=",solo," both=",both)
 var ok := solo == [[["whoosh.wav",-8]],"released",3,3] and both == [[["whoosh.wav",-8],["shield_absorb.wav",-17]],"released",3,3]
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
