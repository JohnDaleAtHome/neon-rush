extends SceneTree
func _init(): call_deferred("run")
func land(g, hazard: bool, shielded: bool = false) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999
 g.shield = shielded
 if hazard:
  var item = g.box(Vector3.ONE, Vector3(0, 0, -0.1), Color.WHITE)
  item.set_meta("kind", "low")
  g.entities.append(item)
 g.height = 0.04
 g.velocity = -9.0
 g._process(0.02)
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(), roundi(p.volume_db), roundi(p.pitch_scale * 100)])
 return [clips, roundi(g.height * 100), roundi(g.velocity * 100), g.hearts, g.shield, roundi(g.guard * 100)]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "mission"
 g.options.sound = true
 var solo := land(g,false,true)
 var save := land(g,true,true)
 var hit := land(g,true)
 print("SHIELD LANDING MIX: solo=",solo," save=",save," hit=",hit)
 var ok: bool = solo == [[["shield_absorb.wav",-21,160]],0,0,3,true,0] and save == [[["shield_absorb.wav",-8,100]],0,0,3,false,80] and hit == [[["hurt.wav",-8,100]],0,0,2,false,120]
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
