extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.toggle_sound()
 var on: Array = []
 for p in g.audio_players: on.append([p.stream.resource_path.get_file(),roundi(p.pitch_scale * 100), roundi(p.volume_db)])
 var on_label: String = g.sound_button.text
 g.toggle_sound()
 var off: int = g.audio_players.size()
 var off_label: String = g.sound_button.text
 print("SOUND TOGGLE: enabled=",on," disabled=",off," labels=",[on_label,off_label])
 var ok := on == [["coin.wav",147,-18]] and off == 0 and on_label == "SOUND ON" and off_label == "SOUND OFF"
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
