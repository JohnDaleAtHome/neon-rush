extends SceneTree
func _init(): call_deferred("run")
func check(g, expire: bool, land: bool) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999
 if land:
  g.height = 0.04
  g.velocity = -9.0
 if expire:
  g.chain = 2
  g.chain_time = 1.01
 g._process(0.02)
 var tones: Array[String] = []
 for p in g.audio_players:
  tones.append(p.stream.resource_path.get_file())
 return [tones, roundi(g.chain_time * 100), roundi(g.height * 100)]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "chase"
 g.options.sound = true
 var safe := check(g, false,true)
 var danger := check(g, true,true)
 var warning := check(g,true,false)
 print("CHAIN REMINDER AND LANDING: safe=",safe," danger=",danger," warning=",warning)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if safe == [["shield_absorb.wav"],0,0] and danger == [["coin.wav"],99,0] and warning == danger else 1)
