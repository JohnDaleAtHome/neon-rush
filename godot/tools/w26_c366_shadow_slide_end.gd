extends SceneTree
func _init(): call_deferred("run")
func check(g, gap: float, release: bool) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999
 if release:
  g.input_action(2)
  g.stop_audio()
  g.slide_time = 0.01
 g.shadow_gap = gap
 g._process(0.02)
 var tones: Array[String] = []
 for p in g.audio_players:
  tones.append(p.stream.resource_path.get_file())
 return [tones, g.shadow_warning_active, roundi(g.slide_time * 100)]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "chase"
 g.options.sound = true
 var safe := check(g, 10.0,true)
 var danger := check(g, 6.005,true)
 var warning := check(g,6.005,false)
 print("SHADOW SLIDE END: safe=",safe," danger=",danger," warning=",warning)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if safe == [["whoosh.wav"],false,0] and danger == [["powerdown.wav"],true,0] and warning == danger else 1)
