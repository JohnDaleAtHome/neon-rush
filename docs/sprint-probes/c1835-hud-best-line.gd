extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.reduced_motion = true
 g.mode = "normal"
 g.start_level()
 g.spawn_time = 999.0
 g.stats["normal"] = {"best": 1234, "distance": 0, "runs": 1}
 g.update_hud()
 print("SCORE_ONLY=", g.hud.text.split("\n")[2])
 g.stats["normal"] = {"best": 0, "distance": 180, "runs": 1}
 g.update_hud()
 print("DIST_ONLY=", g.hud.text.split("\n")[2])
 g.stats["normal"] = {"best": 1234, "distance": 180, "runs": 1}
 g.update_hud()
 print("BOTH=", g.hud.text.split("\n")[2])
 quit()
