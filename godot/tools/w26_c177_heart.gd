extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.options.sound = false
 g.options.light = true
 g.mode = "story"
 g.level = 0
 g.start_level()
 g.stop_audio()
 if g.run_fade != null: g.run_fade.visible = false
 g.hurt()
 await process_frame
 print("H1 FB=", g.pickup_feedback, " HEARTS=", g.hearts)
 g.guard = 0
 g.hurt()
 await process_frame
 print("H2 FB=", g.pickup_feedback, " HEARTS=", g.hearts)
 g.guard = 0
 g.hurt()
 await process_frame
 print("H3 FB=", g.pickup_feedback, " HEARTS=", g.hearts, " BEAT=", g.message.text.split("\n")[0])
 quit(0)
