extends SceneTree
# W26 cycle 726: shield held + magnet running - the status line must name
# both; the magnet countdown is time-critical and was masked by SHIELD READY.
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.rng.seed = 104729
 g.mode = "normal"
 g.pieces = []
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = false
 g.options.light = false
 g.start_level()
 g.stop_audio()
 for t in range(18): g._process(1.0/60.0)
 g.shield = true
 g.magnet_time = 2.4
 g.update_hud()
 print("BOTH: ", g.get("status_label").text)
 g.magnet_time = 0.0
 g.update_hud()
 print("SHIELD-ONLY: ", g.get("status_label").text)
 g.shield = false
 g.magnet_time = 2.4
 g.update_hud()
 print("MAGNET-ONLY: ", g.get("status_label").text)
 quit(0)
