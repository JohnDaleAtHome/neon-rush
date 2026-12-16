extends SceneTree
# W26 cycle 723: once the run passes the stored best, the HUD best line
# names the live record instead of the stale old one.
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
 g.stats["normal"] = {"best": 1234, "distance": 312}
 g.start_level()
 g.stop_audio()
 for t in range(18): g._process(1.0/60.0)
 g.update_hud()
 print("BELOW-BEST: ", g.hud.text.split("\n")[2])
 g.score = 4129.0
 g.distance = 839.0
 g.update_hud()
 print("PAST-BEST: ", g.hud.text.split("\n")[2])
 quit(0)
