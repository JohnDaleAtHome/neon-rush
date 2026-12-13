extends SceneTree
func _init(): call_deferred("run")
func add_treat(g):
 var treat = g.box(Vector3(0.4, 0.4, 0.4), Vector3(0, 0.8, -0.1), Color.WHITE)
 treat.set_meta("kind", "orb")
 g.entities.append(treat)
func coin_count(g) -> int:
 var count := 0
 for p in g.audio_players:
  if p.stream.resource_path.ends_with("coin.wav"): count += 1
 return count
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 g.options.sound = true
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999
 g.magnet_time = 2.0
 for i in range(3): add_treat(g)
 g._process(0.01)
 var shower_cues := coin_count(g)
 var shower_pitch: int = roundi(g.audio_players.back().pitch_scale*100)
 var shower_kept: bool = g.collected == 3 and g.pickup_feedback == "TREAT SHOWER!" and g.chain_bonus == 25
 g.stop_audio()
 add_treat(g)
 g._process(0.01)
 var separate_cues := coin_count(g)
 print("TREATS: shower cues=", shower_cues, " pitch=",shower_pitch," shower intact=", shower_kept, " next pickup cues=", separate_cues, " collected=", g.collected)
 var passed: bool = shower_cues == 1 and shower_pitch == 140 and shower_kept and separate_cues == 1 and g.collected == 4
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if passed else 1)
