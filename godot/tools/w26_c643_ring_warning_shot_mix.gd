extends SceneTree
func _init(): call_deferred("run")
func frame(g, ring_window: bool, fire: bool) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.boss_lane = 1
 g.boss_clock = 9.327 if ring_window else 4.527
 g._process(0.01)
 if fire: g.input_action(3)
 var cues: Array = []
 for i in range(11):
  var before: Array = g.audio_players.duplicate()
  g._process(0.025)
  if i == 10:
   for p in g.audio_players:
    if not before.has(p): cues.append([p.stream.resource_path.get_file(),roundi(p.volume_db)])
 return [g.eclipse_ring_event,cues,g.boss_hp,g.last_open]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "story"
 g.level = 5
 g.pieces = g.PIECES.duplicate()
 g.options.reduced_motion = true
 g.options.sound = true
 var ring := frame(g,true,false)
 var shot := frame(g,false,true)
 var both := frame(g,true,true)
 print("RING WARNING AND SHOT MIX: ring=",ring," shot=",shot," both=",both)
 var ok := ring == ["telegraph",[["powerdown.wav",-19],["ring_telegraph.wav",-8]],3,false] and shot == ["none",[["powerdown.wav",-19],["bolt_warning.wav",-8],["shield_absorb.wav",-17]],3,false] and both == ["telegraph",[["powerdown.wav",-19],["ring_telegraph.wav",-8],["shield_absorb.wav",-17]],3,false]
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
