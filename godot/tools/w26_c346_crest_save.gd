extends SceneTree
func _init(): call_deferred("run")
func crest(g, hazard: bool, shielded: bool) -> Array:
 g.start_level()
 g.spawn_time = 999
 g.input_action(0)
 for i in range(13): g._process(0.025)
 g.stop_audio()
 g.shield = shielded
 if hazard:
  var ring = g.box(Vector3.ONE, Vector3(0, 1.0, -0.1), Color.WHITE)
  ring.set_meta("kind", "tall")
  g.entities.append(ring)
 g._process(0.025)
 var clips: Array = []
 for p in g.audio_players: clips.append(p.stream.resource_path.get_file())
 return [clips, g.hearts, roundi(g.height*100), g.shield, roundi(g.guard * 100)]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "mission"
 g.options.sound = true
 var solo := crest(g,false,true)
 var saved := crest(g,true,true)
 var hit := crest(g,true,false)
 print("CREST SHIELD MIX: solo=",solo," save=",saved," hit=",hit)
 var ok: bool = solo == [["star.wav"],3,144,true,0] and saved == [["shield_absorb.wav"],3,144,false,80] and hit == [["hurt.wav"],2,144,false,120]
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
