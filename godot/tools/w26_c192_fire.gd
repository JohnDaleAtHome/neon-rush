extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.mode = "story"
 g.level = 5
 g.pieces = g.PIECES.duplicate()
 g.start_level()
 g.stop_audio()
 g.refresh_touch_controls()
 await process_frame
 print("FIGHT: fire=", g.controls.get_child(4).visible)
 g.finale = true
 g.refresh_touch_controls()
 await process_frame
 print("FINALE: fire=", g.controls.get_child(4).visible)
 quit(0)
