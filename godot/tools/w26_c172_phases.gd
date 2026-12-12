extends SceneTree
# Mission phase announcements with light mode on (feel gated off).
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.options.sound = false
 g.options.light = true
 g.mode = "mission"
 g.start_level()
 g.stop_audio()
 if g.run_fade != null: g.run_fade.visible = false
 g.mission_cores = 6
 await process_frame
 await process_frame
 print("P1=", g.mission_phase, " FB=", g.pickup_feedback)
 g.mission_time = 20.0
 await process_frame
 await process_frame
 print("P2=", g.mission_phase, " FB=", g.pickup_feedback)
 quit(0)
