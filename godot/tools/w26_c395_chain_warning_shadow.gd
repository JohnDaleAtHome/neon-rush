extends SceneTree
func _init(): call_deferred("run")
func check(g, gap: float) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999
 g.chain = 2
 g.chain_time = 1.01
 g.shadow_gap = gap
 g._process(0.02)
 var tones: Array[int] = []
 for p in g.audio_players:
  tones.append(roundi(p.pitch_scale*100))
 return [tones, g.shadow_warning_active, roundi(g.chain_time * 100)]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "chase"
 g.options.sound = true
 var safe := check(g, 10.0)
 var danger := check(g, 6.005)
 print("CHAIN WARNING AND SHADOW: safe=",safe," danger=",danger)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if safe == [[162],false,99] and danger == [[68],true,99] else 1)
