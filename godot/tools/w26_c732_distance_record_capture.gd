extends SceneTree
# Distance record beaten without beating the score record. Args: <output png>.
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
 g.start_level()
 g.stop_audio()
 for t in range(65): g._process(1.0/60.0)
 g.stats["normal"] = {"best": 1000, "distance": 400}
 g.score = 950
 g.distance = 425
 g.elapsed = 35.0
 g.update_hud()
 print("RECORD-HUD: ", g.hud.text.split("\n")[2])
 await process_frame
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
