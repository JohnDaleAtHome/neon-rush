extends SceneTree
func _init(): call_deferred("run")
func pause_at(g, m: String, distance_m: float, score_pts: float) -> String:
 g.mode = m
 g.start_level()
 g.set_process(false)
 g.distance = distance_m
 g.score = score_pts
 g.toggle_pause()
 var text: String = g.message.text
 g.toggle_pause()
 return text
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.reduced_motion = true
 g.stats["normal"] = {"best": 1000, "distance": 240, "treats": 20, "seconds": 30, "runs": 2}
 g.stats["daily"] = {"best": 3000, "distance": 240, "treats": 20, "seconds": 30, "runs": 2}
 var before_tape := pause_at(g, "normal", 200.0, 500.0)
 var past_tape := pause_at(g, "normal", 260.0, 500.0)
 var daily_card := pause_at(g, "daily", 200.0, 500.0)
 print("TAPE before=",before_tape.split("\n")," past=",past_tape.split("\n")," daily=",daily_card.split("\n"))
 var ok: bool = "Gold tape at 240m." in before_tape and not "passed" in before_tape and "Gold tape at 240m · passed." in past_tape and "Gold tape at 240m." in daily_card
 g.mode = "normal"
 g.start_level()
 g.set_process(false)
 g.distance = 200.0
 g.score = 500.0
 g.toggle_pause()
 g.set_process(true)
 var args := OS.get_cmdline_user_args()
 if args.size() > 0:
  for i in range(6): await process_frame
  assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 print("VERDICT ", "improved" if ok else "not improved")
 quit(0 if ok or (args.size() > 1 and args[1] == "before") else 1)
