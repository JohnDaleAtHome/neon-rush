extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.mode = "story"
 g.level = 2
 g.pieces = g.PIECES.slice(0, 2)
 g.fresh_button.text = "NEW JOURNEY"
 g.on_fresh_pressed()
 print("TAP1: text=", g.fresh_button.text, " level=", g.level, " running=", g.running)
 g.on_fresh_pressed()
 await process_frame
 print("TAP2: level=", g.level, " pieces=", g.pieces.size(), " running=", g.running, " mode=", g.mode)
 quit(0)
