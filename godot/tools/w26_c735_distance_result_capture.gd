extends SceneTree
# Capture a settled result that sets only a distance personal best.
# Args: <output png>.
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
 g.options.buttons = true
 g.options.motion_system = false
 g.options.motion = false
 g.options.light = false
 g.stats["normal"] = {"best": 1000, "distance": 400, "treats": 4, "seconds": 30, "runs": 1}
 g.start_level()
 g.stop_audio()
 for t in range(65): g._process(1.0/60.0)
 g.score = 950
 g.distance = 425
 g.collected = 2
 g.chain_bonus = 20
 g.jump_bonus = 15
 g.risk_bonus = 10
 g.hearts = 1
 g.guard = 0.0
 g.elapsed = 47.0
 g.hurt()
 for t in range(90): g._process(1.0/60.0)
 print("RESULT-RECORD: ", g.message.text.split("\n")[0])
 await process_frame
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
