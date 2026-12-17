extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 assert(not g.options.sound and g.sound_button.text == "TURN SOUND ON")
 print("MUTED: ", g.sound_button.text)
 g.sound_button.pressed.emit()
 assert(g.options.sound and g.sound_button.text == "TURN SOUND OFF")
 print("AUDIBLE: ", g.sound_button.text)
 g.sound_button.pressed.emit()
 assert(not g.options.sound and g.sound_button.text == "TURN SOUND ON")
 print("MUTED AGAIN: ", g.sound_button.text)
 await create_timer(0.7).timeout
 g.queue_free()
 await process_frame
 quit()
