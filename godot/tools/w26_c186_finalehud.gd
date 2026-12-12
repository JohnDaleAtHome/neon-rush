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
 g.boss_hp = 1
 g.update_hud()
 await process_frame
 print("FIGHT=", g.hud.text.replace("\n", " | "))
 g.boss_hp = 0
 g.finale = true
 g.update_hud()
 await process_frame
 print("FINALE=", g.hud.text.replace("\n", " | "))
 quit(0)
