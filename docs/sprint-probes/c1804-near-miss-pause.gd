extends SceneTree
func _init(): call_deferred("run")
func pause_card(g, streak: int, last_hit: float) -> String:
 g.mode = "normal"
 g.start_level()
 g.set_process(false)
 g.elapsed = 10.0
 g.near_miss_streak = streak
 g.near_miss_last = last_hit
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
 g.stats["normal"] = {"best": 0, "distance": 0, "treats": 0, "seconds": 0, "runs": 1}
 var alive := pause_card(g, 3, 8.2)
 var expired := pause_card(g, 3, 5.0)
 var single := pause_card(g, 1, 9.5)
 print("NEAR MISS PAUSE alive=",alive.split("\n")," expired=",expired.split("\n")," single=",single.split("\n"))
 var ok: bool = "Near-miss streak x3 · 2.2s left." in alive and not "Near-miss" in expired and not "Near-miss" in single
 g.mode = "normal"
 g.start_level()
 g.set_process(false)
 g.elapsed = 10.0
 g.near_miss_streak = 3
 g.near_miss_last = 8.2
 g.toggle_pause()
 g.set_process(true)
 var args := OS.get_cmdline_user_args()
 if args.size() > 0:
  for i in range(6): await process_frame
  assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 print("VERDICT ", "improved" if ok else "not improved")
 quit(0 if ok or (args.size() > 1 and args[1] == "before") else 1)
