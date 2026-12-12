extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.audio_players.clear()
 g.toggle_sound()
 var kinds = []
 for p in g.audio_players: kinds.append(p.stream.resource_path if p.stream else "none")
 print("ON: sound=", g.options.sound, " AUDIO=", kinds, " BTN=", g.sound_button.text)
 g.toggle_sound()
 print("OFF: sound=", g.options.sound, " players=", g.audio_players.size(), " BTN=", g.sound_button.text)
 quit(0)
